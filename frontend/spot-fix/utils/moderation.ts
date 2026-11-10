// utils/moderation.ts

interface ValidationResult {
    valid: boolean;
    isValid: boolean;
    message: string;
    reasons: string[];
    scores?: {
        civicComplaint?: number;
        offTopic?: number;
        gibberish?: number;
        spam?: number;
        toxicity?: number;
    };
}

interface ZeroShotResult {
    sequence: string;
    labels: string[];
    scores: number[];
}

interface ToxicityResult {
    label: string;
    score: number;
}

const ZERO_SHOT_MODEL = "Xenova/nli-deberta-v3-small";
const TOXICITY_MODEL = "Xenova/toxic-bert";

const MIN_DESCRIPTION_LENGTH = 10;
const MAX_DESCRIPTION_LENGTH = 2000;

// Stricter thresholds
const CIVIC_THRESHOLD = 0.50;
const OFF_TOPIC_THRESHOLD = 0.50;
const GIBBERISH_THRESHOLD = 0.45;
const SPAM_THRESHOLD = 0.50;
const TOXICITY_THRESHOLD = 0.60;

let zeroShotPipelinePromise: Promise<any> | null = null;
let toxicityPipelinePromise: Promise<any> | null = null;

async function getZeroShotPipeline() {
    if (!zeroShotPipelinePromise) {
        zeroShotPipelinePromise = (async () => {
            const { pipeline } = await import("@huggingface/transformers");
            return pipeline("zero-shot-classification", ZERO_SHOT_MODEL);
        })();
    }
    try {
        return await zeroShotPipelinePromise;
    } catch (error) {
        zeroShotPipelinePromise = null;
        throw error;
    }
}

async function getToxicityPipeline() {
    if (!toxicityPipelinePromise) {
        toxicityPipelinePromise = (async () => {
            const { pipeline } = await import("@huggingface/transformers");
            return pipeline("text-classification", TOXICITY_MODEL);
        })();
    }
    try {
        return await toxicityPipelinePromise;
    } catch (error) {
        toxicityPipelinePromise = null;
        throw error;
    }
}

function detectRepetitiveSpam(text: string): boolean {
    // Detects repeated sequences like "zzzzzzzzzzzz" or keysmash patterns like "asdfghjkl"
    const repeatedChars = /(.)\1{4,}/i;
    const keyboardSmash = /^[asdfghjklqwertyuiopzxcvbnm]+$/i;
    const wordCount = text.trim().split(/\s+/).length;

    if (repeatedChars.test(text) || keyboardSmash.test(text.replace(/\s+/g, ""))) {
        return true;
    }

    if (wordCount < 2 && text.length < MIN_DESCRIPTION_LENGTH) {
        return true;
    }

    return false;
}

function validateBasicInput(text: string): string | null {
    if (!text || typeof text !== "string") {
        return "Please enter a complaint description.";
    }

    const trimmedText = text.trim();

    if (!trimmedText) {
        return "Complaint description cannot be empty.";
    }

    if (trimmedText.length < MIN_DESCRIPTION_LENGTH) {
        return `Description must contain at least ${MIN_DESCRIPTION_LENGTH} characters.`;
    }

    if (trimmedText.length > MAX_DESCRIPTION_LENGTH) {
        return `Description cannot exceed ${MAX_DESCRIPTION_LENGTH} characters.`;
    }

    if (detectRepetitiveSpam(trimmedText)) {
        return "Description appears to be random keysmash, gibberish, or character repetition.";
    }

    return null;
}

async function classifyComplaint(text: string) {
    const classifier = await getZeroShotPipeline();

    const labels = [
        "a genuine civic complaint about a public problem that needs attention from local authorities",
        "an unrelated casual conversation or personal question",
        "meaningless random characters, keysmash, or gibberish text",
        "spam, advertising, promotional content or repeated unwanted messages",
        "explicit, 18+ adult content, profanity, or sexually explicit text"
    ];

    const result: ZeroShotResult = await classifier(text, labels, {
        multi_label: false
    });

    const scores: Record<string, number> = {};
    result.labels.forEach((label, index) => {
        scores[label] = result.scores[index];
    });

    let topLabel = labels[0];
    let maxScore = scores[labels[0]] ?? 0;

    result.labels.forEach((label, index) => {
        if (result.scores[index] > maxScore) {
            maxScore = result.scores[index];
            topLabel = label;
        }
    });

    return {
        civicComplaint: scores[labels[0]] ?? 0,
        offTopic: scores[labels[1]] ?? 0,
        gibberish: scores[labels[2]] ?? 0,
        spam: scores[labels[3]] ?? 0,
        adultContent: scores[labels[4]] ?? 0,
        topLabel,
        maxScore
    };
}

async function detectToxicity(text: string): Promise<number> {
    const classifier = await getToxicityPipeline();
    const result = await classifier(text);
    const predictions: ToxicityResult[] = Array.isArray(result?.[0]) ? result[0] : result;

    if (!Array.isArray(predictions)) {
        throw new Error("Unexpected toxicity model response.");
    }

    const toxicPrediction = predictions.find(
        (prediction) => prediction.label.toLowerCase() === "toxic"
    );

    return toxicPrediction?.score ?? 0;
}

export async function validateTicketContent(text: string): Promise<ValidationResult> {
    const trimmedText = text?.trim() ?? "";
    const reasons: string[] = [];

    const basicError = validateBasicInput(trimmedText);
    if (basicError) {
        return {
            valid: false,
            isValid: false,
            message: basicError,
            reasons: [basicError]
        };
    }

    try {
        const [classification, toxicityScore] = await Promise.all([
            classifyComplaint(trimmedText),
            detectToxicity(trimmedText)
        ]);

        if (
            classification.topLabel === "meaningless random characters, keysmash, or gibberish text" ||
            classification.gibberish > GIBBERISH_THRESHOLD
        ) {
            reasons.push("Description appears to be random characters or gibberish.");
        }

        if (
            classification.topLabel === "an unrelated casual conversation or personal question" ||
            classification.offTopic > OFF_TOPIC_THRESHOLD
        ) {
            reasons.push("Description is off-topic and not related to public civic issues.");
        }

        if (
            classification.topLabel === "spam, advertising, promotional content or repeated unwanted messages" ||
            classification.spam > SPAM_THRESHOLD
        ) {
            reasons.push("Description is flagged as promotional spam or repetitive content.");
        }

        if (
            classification.civicComplaint < CIVIC_THRESHOLD &&
            classification.topLabel !== "a genuine civic complaint about a public problem that needs attention from local authorities"
        ) {
            reasons.push("This description is not recognized as a genuine civic complaint.");
        }

        if (reasons.length > 0) {
            return {
                valid: false,
                isValid: false,
                message: reasons[0],
                reasons,
                scores: {
                    civicComplaint: classification.civicComplaint,
                    offTopic: classification.offTopic,
                    gibberish: classification.gibberish,
                    spam: classification.spam,
                    toxicity: toxicityScore
                }
            };
        }

        return {
            valid: true,
            isValid: true,
            message: "Your complaint passed AI validation.",
            reasons: [],
            scores: {
                civicComplaint: classification.civicComplaint,
                offTopic: classification.offTopic,
                gibberish: classification.gibberish,
                spam: classification.spam,
                toxicity: toxicityScore
            }
        };

    } catch (error) {
        console.error("Hugging Face moderation error:", error);
        return {
            valid: false,
            isValid: false,
            message: "AI validation is currently unavailable. Please try again.",
            reasons: ["Unable to complete AI content validation."]
        };
    }
}