"use client";

import { useState, useEffect } from "react";
import SelectLocationCard from "../issue-components/SelectLocationCard";
import SpeechToTextCard from "../issue-components/SpeechToTextCard";
import AttachmentsCard from "../issue-components/AttachmentsCard";
import CameraCard from "../issue-components/CameraCard";
import { TicketResourceApi, LocationResourceApi, AttachmentResourceApi } from "@/src/app/shared/api";
import type { LocationDTO } from "@/src/app/shared/api/models/LocationDTO";
import type { AttachmentDTO } from "@/src/app/shared/api/models/AttachmentDTO";
import { validateTicketContent } from "@/utils/moderation"; // Imported the moderation function

import "./IssueRaise.css";

const convertFileToBase64 = (file: File): Promise<string> => {
  return new Promise((resolve, reject) => {
    const reader = new FileReader();
    reader.readAsDataURL(file);
    reader.onload = () => {
      const result = reader.result as string;
      const base64Clean = result.split(",")[1] || result;
      resolve(base64Clean);
    };
    reader.onerror = (error) => reject(error);
  });
};

export default function IssueRaise() {
  const [speech, setSpeech] = useState("");
  const [selectedLocation, setSelectedLocation] = useState<LocationDTO | undefined>(undefined);
  const [attachments, setAttachments] = useState<File[]>([]);
  const [showMessage, setShowMessage] = useState(true);
  const [isSavingLocation, setIsSavingLocation] = useState(false);
  const [isCheckingAI, setIsCheckingAI] = useState(false); //AI Validation Loading State
  const [errorMessage, setErrorMessage] = useState(""); // To display an error message
  const [isMounted, setIsMounted] = useState(false);

  useEffect(() => {
    setIsMounted(true);
  }, []);

  const locationApi = new LocationResourceApi();
  const ticketApi = new TicketResourceApi();
  const attachmentsApi = new AttachmentResourceApi();

  const eventSpeech = (mySpeech: string) => {
    setSpeech(mySpeech);
    setErrorMessage(""); //To remove the old error when typing something new
  };

  const eventSelectLocation = async (mySelectLocation: LocationDTO) => {
    try {
      setIsSavingLocation(true);
      if (!mySelectLocation.id) {
        const savedLoc = await locationApi.createLocation({
          locationDTO: {
            addressText: mySelectLocation.addressText || "Selected Location",
            latitude: mySelectLocation.latitude,
            longitude: mySelectLocation.longitude,
            landmark: mySelectLocation.landmark,
            ward: mySelectLocation.ward || { id: 1 },
          },
        });
        setSelectedLocation(savedLoc);
      } else {
        setSelectedLocation(mySelectLocation);
      }
    } catch (err) {
      console.error("Failed to save location to DB:", err);
      alert("Error saving location. Please try again.");
    } finally {
      setIsSavingLocation(false);
    }
  };

  const eventAttachments = (myAttachments: File[]) => {
    setAttachments(myAttachments);
  };

  useEffect(() => {
    const timer = setTimeout(() => {
      setShowMessage(false);
    }, 5000);

    return () => clearTimeout(timer);
  }, []);

  const locationSelect = () => {
    if (!navigator.geolocation) {
      alert("Geolocation is not supported by your browser.");
      return;
    }

    setIsSavingLocation(true);
    navigator.geolocation.getCurrentPosition(
      async (position) => {
        try {
          const lat = position.coords.latitude;
          const lng = position.coords.longitude;

          const savedLoc = await locationApi.createLocation({
            locationDTO: {
              addressText: `GPS Point (${lat.toFixed(4)}, ${lng.toFixed(4)})`,
              landmark: null,
              latitude: lat,
              longitude: lng,
              ward: { id: 1 },
            },
          });

          setSelectedLocation(savedLoc);
          alert("Current location saved successfully!");
        } catch (error) {
          console.error("Failed to store GPS location in DB:", error);
          alert("Could not save location to database.");
        } finally {
          setIsSavingLocation(false);
        }
      },
      (error) => {
        console.error("Location access error:", error);
        setIsSavingLocation(false);
        alert("Failed to access GPS location.");
      }
    );
  };

  const ticketAndAttachmentsCreation = async () => {
    if (!selectedLocation || !selectedLocation.id) {
      alert("Please select and save a location first.");
      return;
    }

    if (!speech.trim()) {
      alert("Please provide a description or speech input for the issue.");
      return;
    }

    try {
      setErrorMessage("");
      setIsCheckingAI(true);

      //  AI & Spam Moderation Check
      const validation = await validateTicketContent(speech);
      if (!validation.isValid) {
        setErrorMessage(validation.reason || "Invalid or inappropriate content detected.");
        setIsCheckingAI(false);
        return;
      }

      setIsCheckingAI(false);


      const createdTicket = await ticketApi.createTicket({
        ticketDTO: {
          title: speech.slice(0, 50) || "Untitled Issue",
          description: speech,
          location: { id: selectedLocation.id },
          status: "OPEN",
          priority: "MEDIUM",
          visibility: "PUBLIC",
          category: "OTHER",
          createdDate: new Date(),
          deleted: false,
          reportedBy: { id: 1 },
          ward: { id: 1 },
          assignedDepartment: { id: 1 },
        },
      });

      console.log("Ticket created:", createdTicket);

      // Loop through all selected attachments and upload each one
      if (attachments.length > 0 && createdTicket?.id) {
        for (const file of attachments) {
          try {
            const base64Data = await convertFileToBase64(file);

            const attachmentPayload: AttachmentDTO = {
              id: null as any,
              attachmentType: file.type.startsWith("image/") ? "IMAGE" : "DOCUMENT",
              fileName: file.name,
              file: base64Data,
              filePath: `uploads/${file.name}`,
              fileType: file.type,
              fileSize: file.size,
              checksum: null,
              uploadedDate: new Date() as any,
              fileContentType: file.type,
              transcript: null,
              durationSeconds: null,
              language: "en",
              deleted: false,
              updatedDate: null,
              deletedDate: null,
              wardProposal: null,
              milestoneAudit: null,
              ticket: {
                id: createdTicket.id,
                createdDate: createdTicket.createdDate ? new Date(createdTicket.createdDate) : new Date(),
              } as any,
              uploadedBy: createdTicket.reportedBy || ({ id: 1 } as any),
            };

            await attachmentsApi.createAttachment({
              attachmentDTO: attachmentPayload as any,
            });

            console.log(`Attachment ${file.name} created successfully!`);
          } catch (attError: any) {
            console.error(`Failed to upload attachment ${file.name}:`, attError);
          }
        }
      }

      alert("Ticket & Attachments successfully created!");
      setAttachments([]);
      setSpeech("");
    } catch (error: any) {
      console.error("Full API Error:", error);
      setIsCheckingAI(false);
      alert("Failed to process request. Check network or file size.");
    }
  };

  if (!isMounted) return null;

  return (
    <div className="page-overlay">
      <div className="mobile-frame">
        {/* Top Header Bar */}
        <div className="top-header">
          <h1 className="header-title">♻️ Spot Fix</h1>
          <div className="header-icons">
            <span>❤️</span>
            <span>✈️</span>
          </div>
        </div>

        {/* Content Body */}
        <div className="content-body">
          {showMessage && (
            <div className="welcome-message">
              🗣️ Hello! Welcome to <strong>Fix My Area</strong>. Please tell me the complaint you would like to register.
            </div>
          )}


          {errorMessage && (
            <div style={{ background: "#fee2e2", color: "#991b1b", padding: "10px", margin: "10px", borderRadius: "8px", fontSize: "14px", border: "1px solid #f87171" }}>
              ⚠️ {errorMessage}
            </div>
          )}

          <div className="cards-container">
            <div className="card-item">
              <SpeechToTextCard onSendSpeech={eventSpeech} />
            </div>

            <div className="card-item">
              <AttachmentsCard onSendAttachments={eventAttachments} />
            </div>

            <div className="card-item">
              <CameraCard onSendAttachemnts={(file) => {
                if (file) setAttachments(prev => [...prev, file].slice(0, 5));
              }} />
            </div>

            <div className="card-item">
              <SelectLocationCard onSendLocation={eventSelectLocation} />
            </div>
          </div>
        </div>

        {/* Actions & Buttons Footer */}
        <div className="footer-actions">
          <button
            onClick={locationSelect}
            disabled={isSavingLocation}
            className="btn-location"
          >
            {isSavingLocation ? "Saving Location..." : "📍 Use Current Location"}
          </button>

          <button
            onClick={ticketAndAttachmentsCreation}
            disabled={!selectedLocation?.id || isSavingLocation || isCheckingAI}
            className="btn-submit"
          >
            {isCheckingAI ? "AI Checking Content..." : "🚀 Create Ticket"}
          </button>

          {selectedLocation?.id && (
            <p className="success-text">
              ✅ Location saved successfully (ID: {selectedLocation.id})
            </p>
          )}
        </div>
      </div>
    </div>
  );
}