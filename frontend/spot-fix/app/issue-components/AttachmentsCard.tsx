"use client";

import { useState } from "react";
import { FiImage, FiTrash2 } from "react-icons/fi";
import "../issue-components/css/AttachmentsCard.css";

// Optional: Compression helper function directly inside or imported
const compressImage = async (file: File, maxWidth = 1200, quality = 0.8): Promise<File> => {
    return new Promise((resolve, reject) => {
        // If it's a PDF or non-image document, skip compression and return original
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

export default function AttachmentsCard({ onSendAttachments }: { onSendAttachments: (file: File | null) => void }) {
    const [file, setFile] = useState<File | null>(null);
    const [isCompressing, setIsCompressing] = useState(false);

    const handleFileChange = async (e: React.ChangeEvent<HTMLInputElement>) => {
        const selectedFile = e.target.files?.[0] || null;
        if (!selectedFile) {
            setFile(null);
            onSendAttachments(null);
            return;
        }

        try {
            setIsCompressing(true);
            // Compress image before passing to state / parent component
            const optimizedFile = await compressImage(selectedFile, 1200, 0.8);

            setFile(optimizedFile);
            onSendAttachments(optimizedFile);
        } catch (error) {
            console.error("Error compressing image:", error);
            // Fallback to original file if compression fails
            setFile(selectedFile);
            onSendAttachments(selectedFile);
        } finally {
            setIsCompressing(false);
        }
    };

    const handleClear = () => {
        setFile(null);
        onSendAttachments(null);
    };

    return (
        <div className="attachment-card">
            <input
                id="fileInput"
                type="file"
                className="file-input"
                accept="image/*, .heic, .heif, .avif, .webp, .pdf, .doc, .docx"
                onChange={handleFileChange}
            />

            <label htmlFor="fileInput" className="upload-box">
                <FiImage className="upload-icon" />
                <h3>{isCompressing ? "Optimizing Photo..." : "Add Photo"}</h3>
                <p>{file ? file.name : "Tap to choose from gallery"}</p>
                <small>{isCompressing ? "Please wait..." : "JPG, PNG up to 10MB"}</small>
            </label>

            {file && !isCompressing && (
                <div className="button-group">
                    <button type="button" className="clear-btn" onClick={handleClear}>
                        <FiTrash2 /> Clear Selection
                    </button>
                </div>
            )}
        </div>
    );
}