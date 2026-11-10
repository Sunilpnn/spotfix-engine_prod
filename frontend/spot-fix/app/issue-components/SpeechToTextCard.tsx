"use client";

import { useRef, useState, useEffect } from "react";
import {
    FiMic,
    FiTrash2,
    FiSquare,
} from "react-icons/fi";

import "../issue-components/css/SpeechToTextCard.css";

interface Props {
    onSendSpeech?: (text: string) => void;
}

export default function SpeechToTextCard({ onSendSpeech }: Props) {
    const recognitionRef = useRef<any>(null);

    const [text, setText] = useState("");
    const [isRecording, setIsRecording] = useState(false);
    const [isSupported, setIsSupported] = useState(false);

    useEffect(() => {
        try {
            if (typeof window !== "undefined") {
                const SpeechRec =
                    (window as any).SpeechRecognition ||
                    (window as any).webkitSpeechRecognition;
                if (SpeechRec) {
                    setIsSupported(true);
                }
            }
        } catch (e) {
            console.error("Speech support check failed:", e);
        }
    }, []);

    const startListening = () => {
        if (typeof window === "undefined") return;

        try {
            const SpeechRecognition =
                (window as any).SpeechRecognition ||
                (window as any).webkitSpeechRecognition;

            if (!SpeechRecognition) {
                alert("Speech recognition is not supported on this browser.");
                return;
            }

            const recognition = new SpeechRecognition();
            recognition.lang = "ml-IN";
            recognition.continuous = true;
            recognition.interimResults = true;

            recognition.onresult = (event: any) => {
                try {
                    let transcript = "";
                    for (let i = 0; i < event.results.length; i++) {
                        transcript += event.results[i][0].transcript + " ";
                    }
                    setText(transcript);
                    if (onSendSpeech) {
                        onSendSpeech(transcript);
                    }
                } catch (err) {
                    console.error("Error processing speech result:", err);
                }
            };

            recognition.onend = () => {
                setIsRecording(false);
            };

            recognition.onerror = (event: any) => {
                console.warn("Speech recognition warning/error:", event?.error);
                setIsRecording(false);
            };

            recognition.start();
            recognitionRef.current = recognition;
            setIsRecording(true);
        } catch (error) {
            console.error("Could not start speech recognition:", error);
            setIsRecording(false);
            alert("Microphone could not be started. Please type your description manually.");
        }
    };

    const stopListening = () => {
        try {
            if (recognitionRef.current) {
                recognitionRef.current.stop();
            }
        } catch (e) {
            console.error(e);
        } finally {
            setIsRecording(false);
        }
    };

    const clearText = () => {
        try {
            if (recognitionRef.current) {
                recognitionRef.current.abort();
            }
        } catch (e) {
            console.error(e);
        }
        setText("");
        setIsRecording(false);

        if (onSendSpeech) {
            onSendSpeech("");
        }
    };

    return (
        <div className="speech-card">
            <div className="speech-header">
                <div className="speech-title">
                    <FiMic className="title-icon" />
                    <h2>Describe the Issue</h2>
                </div>
                <button
                    type="button"
                    className="clear-btn"
                    onClick={clearText}
                >
                    <FiTrash2 />
                    Clear
                </button>
            </div>

            <textarea
                className="text-input"
                placeholder="Speak or type to describe the issue..."
                value={text}
                maxLength={1000}
                onChange={(e) => {
                    setText(e.target.value);
                    if (onSendSpeech) {
                        onSendSpeech(e.target.value);
                    }
                }}
            />

            <div className="character-count">
                {text.length}/1000
            </div>

            <div className="button-row">
                <button
                    type="button"
                    className="record-btn"
                    onClick={startListening}
                    disabled={isRecording}
                >
                    <FiMic />
                    {isRecording ? "Listening..." : "Start Recording"}
                </button>

                <button
                    type="button"
                    className="stop-btn"
                    onClick={stopListening}
                    disabled={!isRecording}
                >
                    <FiSquare />
                    Stop Recording
                </button>
            </div>
        </div>
    );
}