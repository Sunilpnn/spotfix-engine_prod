// utils/moderation.ts

interface ValidationResult {
    valid: boolean;
    isValid: boolean;
    message: string;
    reasons: string[];
    scores?: {
        civicComplaint?: number;
        gibberish?: number;
        toxicity?: number;
    };
}

interface ZeroShotResult {
    sequence: string;
    labels: string[];
    scores: number[];
}

// ==========================================
// MODEL CONFIGURATION
// ==========================================

const ZERO_SHOT_MODEL =
    "Xenova/mDeBERTa-v3-base-xnli-multilingual-nli-2mil7";

const MIN_DESCRIPTION_LENGTH = 10;
const MAX_DESCRIPTION_LENGTH = 2000;

const CIVIC_THRESHOLD = 0.30;
const GIBBERISH_THRESHOLD = 0.45;
const INAPPROPRIATE_THRESHOLD = 0.40;

let zeroShotPipelinePromise: Promise<any> | null = null;

// ==========================================
// AI CLASSIFICATION LABELS
// ==========================================

const LABELS = [

    // Genuine civic complaints
    "a genuine civic complaint reporting a public infrastructure problem, environmental problem, or public safety hazard that requires attention from local government authorities. Examples include potholes, damaged roads, broken tree branches, dangerous trees, falling branches, trees blocking roads, dangerous trees near schools, garbage, drainage problems, water leakage, streetlights, electricity issues, and pedestrian safety concerns. The complaint can be written in Malayalam or English.",

    // Gibberish
    "meaningless random characters, keyboard smashing, repeated characters, gibberish, or completely nonsensical text.",

    // Inappropriate content
    "abusive, hateful, threatening, sexually explicit, obscene, insulting, or inappropriate content."
];
// ==========================================
// GREETING DETECTION
// ==========================================

const GREETINGS_REGEX =
    /^(good\s*(morning|afternoon|evening|night|day)|hello|hi|hey|namaskaram|namaste|greetings)(\s+sir)?[!. ]*$/i;

// ==========================================
// PROFANITY DETECTION
// ==========================================

const PROFANITY_REGEX =
    /\b(fuck|shit|bitch|bastard|asshole|cunt|dick|mayire|pulo|thendi|patti|myr|myru|myre|oombu|kundann|koothichi|thayaoli|naaye)\b/i;

// ==========================================
// LOAD AI MODEL (CACHED)
// ==========================================

async function getZeroShotPipeline() {

    if (!zeroShotPipelinePromise) {

        zeroShotPipelinePromise = (async () => {

            const { pipeline } = await import(
                "@huggingface/transformers"
            );

            return pipeline(
                "zero-shot-classification",
                ZERO_SHOT_MODEL,
                {
                    dtype: "q8"
                }
            );

        })();

    }

    try {

        return await zeroShotPipelinePromise;

    } catch (error) {

        zeroShotPipelinePromise = null;
        throw error;

    }
}

// ==========================================
// GREETING VALIDATION
// ==========================================

function detectGreeting(text: string): boolean {

    return GREETINGS_REGEX.test(text.trim());

}

// ==========================================
// GIBBERISH DETECTION
// ==========================================

function detectGibberish(text: string): boolean {

    const repeatedChars = /(.)\1{5,}/u;

    const normalizedText = text
        .trim()
        .replace(/\s+/g, "")
        .toLowerCase();

    const keyboardPatterns = [
        "asdfghjkl",
        "qwertyuiop",
        "zxcvbnm",
        "123456789"
    ];


    if (repeatedChars.test(text)) {
        return true;
    }

    return keyboardPatterns.some(pattern =>
        normalizedText.includes(pattern)
    );

}

// ==========================================
// BASIC VALIDATION
// ==========================================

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

    if (detectGreeting(trimmedText)) {
        return "Greeting messages cannot be submitted as civic complaints.";
    }

    if (detectGibberish(trimmedText)) {
        return "Description contains gibberish or repetitive characters.";
    }

    if (PROFANITY_REGEX.test(trimmedText)) {
        return "Description contains offensive or abusive language.";
    }

    return null;

}

// ==========================================
// AI CLASSIFICATION
// ==========================================

async function classifyComplaint(text: string) {

    const classifier = await getZeroShotPipeline();

    const result: ZeroShotResult = await classifier(
        text.slice(0, 1000),
        LABELS,
        {
            multi_label: false
        }
    );

    const scores: Record<string, number> = {};

    result.labels.forEach((label, index) => {
        scores[label] = result.scores[index];
    });

    return {
        civicComplaint: scores[LABELS[0]] ?? 0,
        gibberish: scores[LABELS[1]] ?? 0,
        inappropriate: scores[LABELS[2]] ?? 0,
        topLabel: result.labels[0],
        topScore: result.scores[0] ?? 0
    };

}

// ==========================================
// MAIN VALIDATION
// ==========================================

export async function validateTicketContent(
    text: string
): Promise<ValidationResult> {

    const trimmedText = text?.trim() ?? "";

    // STEP 1: Basic validation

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

        // STEP 2: AI validation

        const startTime = performance.now();

        const classification = await classifyComplaint(
            trimmedText
        );

        const endTime = performance.now();

        console.log("AI Classification:", classification);

        console.log(
            `AI Validation Time: ${(endTime - startTime).toFixed(2)} ms`
        );

        const reasons: string[] = [];

        // STEP 3: Offensive content

        if (
            classification.inappropriate >= INAPPROPRIATE_THRESHOLD
        ) {

            reasons.push(
                "Description contains offensive or inappropriate content."
            );

        }

        // STEP 4: Gibberish

        if (
            classification.gibberish >= GIBBERISH_THRESHOLD
        ) {

            reasons.push(
                "Description appears to contain meaningless or gibberish text."
            );

        }

        // STEP 5: Civic complaint

        if (
            classification.civicComplaint < CIVIC_THRESHOLD
        ) {

            reasons.push(
                "Description does not appear to describe a genuine civic complaint."
            );

        }

        // STEP 6: Final result

        if (reasons.length > 0) {

            return {
                valid: false,
                isValid: false,
                message: reasons[0],
                reasons,
                scores: {
                    civicComplaint: classification.civicComplaint,
                    gibberish: classification.gibberish,
                    toxicity: classification.inappropriate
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
                gibberish: classification.gibberish,
                toxicity: classification.inappropriate
            }
        };

    } catch (error) {

        console.error("Moderation AI Error:", error);

        return {
            valid: false,
            isValid: false,
            message: "AI validation is currently unavailable. Please try again.",
            reasons: [
                "Unable to complete AI content validation."
            ]
        };

    }

}