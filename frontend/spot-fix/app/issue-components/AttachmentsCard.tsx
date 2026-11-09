"use client";

import { useState } from "react";
import { FiImage, FiTrash2, FiX } from "react-icons/fi";
import "../issue-components/css/AttachmentsCard.css";

// Compression helper function
const compressImage = async (file: File, maxWidth = 1200, quality = 0.8): Promise<File> => {
    return new Promise((resolve, reject) => {
        if (!file.type.startsWith("image/")) {
            resolve(file);
            return;
        }

        const reader = new FileReader();
        reader.readAsDataURL(file);

        reader.onload = (event) => {
            const img = new Image();
            img.src = event.target?.result as string;

            img.onload = () => {
                const canvas = document.createElement("canvas");
                let width = img.width;
                let height = img.height;

                if (width > maxWidth) {
                    height = Math.round((height * maxWidth) / width);
                    width = maxWidth;
                }

                canvas.width = width;
                canvas.height = height;

                const ctx = canvas.getContext("2d");
                ctx?.drawImage(img, 0, 0, width, height);

                canvas.toBlob(
                    (blob) => {
                        if (!blob) {
                            reject(new Error("Canvas to Blob conversion failed"));
                            return;
                        }
                        const compressedFile = new File([blob], file.name, {
                            type: "image/jpeg",
                            lastModified: Date.now(),
                        });
                        resolve(compressedFile);
                    },
                    "image/jpeg",
                    quality
                );
            };

            img.onerror = (error) => reject(error);
        };

        reader.onerror = (error) => reject(error);
    });
};

export default function AttachmentsCard({ onSendAttachments }: { onSendAttachments: (files: File[]) => void }) {
    const [files, setFiles] = useState<File[]>([]);
    const [isCompressing, setIsCompressing] = useState(false);

    const handleFileChange = async (e: React.ChangeEvent<HTMLInputElement>) => {
        const selectedFiles = Array.from(e.target.files || []);
        if (selectedFiles.length === 0) return;

        // Calculate remaining slots up to the 5-file limit
        const remainingSlots = 5 - files.length;
        if (remainingSlots <= 0) return;

        const filesToProcess = selectedFiles.slice(0, remainingSlots);

        try {
            setIsCompressing(true);

            // Compress all selected images in parallel
            const compressionPromises = filesToProcess.map(file => compressImage(file, 1200, 0.8));
            const optimizedFiles = await Promise.all(compressionPromises);

            const updatedFiles = [...files, ...optimizedFiles];
            setFiles(updatedFiles);
            onSendAttachments(updatedFiles);
        } catch (error) {
            console.error("Error compressing images:", error);
            // Fallback to original files if compression fails
            const updatedFiles = [...files, ...filesToProcess];
            setFiles(updatedFiles);
            onSendAttachments(updatedFiles);
        } finally {
            setIsCompressing(false);
            // Reset input value so selecting the same file again triggers change if needed
            e.target.value = "";
        }
    };

    const handleRemoveFile = (indexToRemove: number) => {
        const updatedFiles = files.filter((_, index) => index !== indexToRemove);
        setFiles(updatedFiles);
        onSendAttachments(updatedFiles);
    };

    const handleClearAll = () => {
        setFiles([]);
        onSendAttachments([]);
    };

    return (
        <div className="attachment-card">
            <input
                id="fileInput"
                type="file"
                className="file-input"
                multiple
                accept="image/*, .heic, .heif, .avif, .webp, .pdf, .doc, .docx"
                onChange={handleFileChange}
                disabled={files.length >= 5}
            />

            <label htmlFor="fileInput" className={`upload-box ${files.length >= 5 ? "disabled" : ""}`}>
                <FiImage className="upload-icon" />
                <h3>{isCompressing ? "Optimizing Photos..." : files.length >= 5 ? "Maximum 5 files reached" : "Add Photos"}</h3>
                <p>{files.length > 0 ? `${files.length} of 5 files selected` : "Tap to choose from gallery"}</p>
                <small>{isCompressing ? "Please wait..." : "JPG, PNG up to 10MB (Max 5)"}</small>
            </label>

            {/* Display list of selected files with remove options */}
            {files.length > 0 && (
                <div className="file-list-preview">
                    {files.map((f, index) => (
                        <div key={index} className="file-preview-item">
                            <span className="file-name" title={f.name}>{f.name}</span>
                            <button
                                type="button"
                                className="remove-file-btn"
                                onClick={() => handleRemoveFile(index)}
                                aria-label="Remove file"
                            >
                                <FiX />
                            </button>
                        </div>
                    ))}

                    <div className="button-group">
                        <button type="button" className="clear-btn" onClick={handleClearAll} disabled={isCompressing}>
                            <FiTrash2 /> Clear All
                        </button>
                    </div>
                </div>
            )}
        </div>
    );
}