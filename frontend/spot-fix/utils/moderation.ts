let zeroShotClassifier: any = null;
let toxicClassifier: any = null;

// Cache model loading promises to prevent duplicate initialization
let pipelinePromise: Promise<any> | null = null;
let zeroShotPromise: Promise<any> | null = null;
let toxicPromise: Promise<any> | null = null;


// ==========================================
// 1. LOAD TRANSFORMERS.JS
// ==========================================

async function getPipeline() {

    // Prevent execution during Next.js server-side rendering
    if (typeof window === 'undefined') {
        return null;
    }

    try {

        // Reuse the existing pipeline import
        if (!pipelinePromise) {

            pipelinePromise = (async () => {

                // Normal dynamic import.
                // Let Turbopack resolve and bundle the npm package.
                const mod = await import('@xenova/transformers');

                const pipeline = mod.pipeline;
                const env = mod.env;

                if (env) {
                    env.allowLocalModels = false;
                }

                console.log("Transformers.js loaded successfully");

                return pipeline;

            })().catch(error => {

                // Allow retry if loading fails
                pipelinePromise = null;

                throw error;
            });
        }

        return await pipelinePromise;

    } catch (error) {

        console.error(
            "Failed to load Transformers.js:",
            error
        );

        return null;
    }
}


// ==========================================
// 2. LOAD ZERO-SHOT CLASSIFIER
// ==========================================

async function getZeroShotClassifier(pipeline: any) {

    if (zeroShotClassifier) {
        return zeroShotClassifier;
    }

    if (!zeroShotPromise) {

        zeroShotPromise = pipeline(
            'zero-shot-classification',
            'Xenova/nli-deberta-v3-small'
        ).then((model: any) => {

            zeroShotClassifier = model;

            console.log("Zero-shot model loaded successfully");

            return model;

        }).catch((error: any) => {

            zeroShotPromise = null;

            throw error;
        });
    }

    return await zeroShotPromise;
}


// ==========================================
// 3. LOAD TOXICITY CLASSIFIER
// ==========================================

async function getToxicClassifier(pipeline: any) {

    if (toxicClassifier) {
        return toxicClassifier;
    }

    if (!toxicPromise) {

        toxicPromise = pipeline(
            'text-classification',
            'Xenova/toxic-bert'
        ).then((model: any) => {

            toxicClassifier = model;

            console.log("Toxicity model loaded successfully");

            return model;

        }).catch((error: any) => {

            toxicPromise = null;

            throw error;
        });
    }

    return await toxicPromise;
}


// ==========================================
// 4. MAIN TICKET VALIDATION FUNCTION
// ==========================================

export async function validateTicketContent(
    text: string
): Promise<{
    isValid: boolean;
    reason?: string;
}> {

    if (typeof window === 'undefined') {
        return { isValid: true };
    }

    const originalText = text;
    const trimmed = text.trim().toLowerCase();


    // ======================================
    // CHECK 1: EMPTY CONTENT
    // ======================================

    if (!trimmed) {

        return {
            isValid: false,
            reason: "Complaint description cannot be empty."
        };
    }


    // ======================================
    // CHECK 2: REPEATED CHARACTER SPAM
    // ======================================

    const repeatedCharRegex = /(.)\1{6,}/i;

    if (repeatedCharRegex.test(originalText)) {

        return {
            isValid: false,
            reason: "Please provide a valid description. Repeated characters are not allowed."
        };
    }


    // ======================================
    // CHECK 3: MINIMUM LENGTH
    // ======================================

    if (trimmed.length < 10) {

        return {
            isValid: false,
            reason: "Complaint description is too short. Please describe the issue in detail (at least 10 characters)."
        };
    }


    // ======================================
    // CHECK 4: BAD WORDS BLACKLIST
    // ======================================

    const badWordsBlacklist = [
        "fuck",
        "f**k",
        "shit",
        "sh*t",
        "stupid",
        "stupit",
        "stutid",
        "idiot",
        "asshole",
        "bitch",
        "bastard",
        "crap",
        "sex",
        "porn",
        "18+"
    ];

    const containsBadWord = badWordsBlacklist.some(word => {

        const escapedWord = word.replace(
            /[.*+?^${}()|[\]\\]/g,
            '\\$&'
        );

        const regex = new RegExp(
            `(^|\\W)${escapedWord}(?=$|\\W)`,
            'i'
        );

        return regex.test(trimmed);
    });

    if (containsBadWord) {

        return {
            isValid: false,
            reason: "Your post contains inappropriate language and cannot be submitted."
        };
    }


    // ======================================
    // CHECK 5: ZERO-SHOT CLASSIFICATION
    // ======================================

    try {

        const pipeline = await getPipeline();

        if (pipeline) {

            const classifier = await getZeroShotClassifier(
                pipeline
            );

            const candidateLabels = [

                "civic complaint or infrastructure issue",

                "casual conversation, greeting, movie script, or song"

            ];

            const result = await classifier(
                originalText,
                candidateLabels
            );

            const topLabel = result.labels[0];
            const topScore = result.scores[0];

            console.log("Zero-shot classification:", result);

            if (
                topLabel === "casual conversation, greeting, movie script, or song"
                && topScore >= 0.45
            ) {

                return {
                    isValid: false,
                    reason: "Your submission appears to be off-topic (e.g., casual chat, greetings, or stories). Please enter a valid civic complaint."
                };
            }
        }

    } catch (error) {

        console.error(
            "AI Zero-shot model error:",
            error
        );

        // Fallback validation if AI model fails

        const casualGreetings = [
            "hello",
            "good morning",
            "good evening",
            "how are you",
            "weekend",
            "coffee",
            "brother"
        ];

        const containsGreeting = casualGreetings.some(
            greeting => trimmed.includes(greeting)
        );

        const civicWords = [
            "road",
            "pothole",
            "waste",
            "water",
            "light",
            "garbage",
            "drain",
            "pipe",
            "clean",
            "street",
            "sewage",
            "electricity"
        ];

        const containsCivicWord = civicWords.some(
            word => trimmed.includes(word)
        );

        if (containsGreeting && !containsCivicWord) {

            return {
                isValid: false,
                reason: "Your submission appears to be off-topic. Please enter a valid civic complaint."
            };
        }
    }


    // ======================================
    // CHECK 6: TOXICITY DETECTION
    // ======================================

    try {

        const pipeline = await getPipeline();

        if (pipeline) {

            const classifier = await getToxicClassifier(
                pipeline
            );

            const results = await classifier(
                originalText,
                { topk: null }
            );

            console.log("Toxicity classification:", results);

            const toxicLabels = [
                'toxicity',
                'severe_toxicity',
                'obscene',
                'threat',
                'insult',
                'identity_hate'
            ];

            // Handle both flat and nested classification results
            const flattenedResults = Array.isArray(results)
                ? results.flat()
                : [results];

            for (const res of flattenedResults) {

                if (
                    toxicLabels.includes(res.label) &&
                    res.score > 0.3
                ) {

                    return {
                        isValid: false,
                        reason: "Your post contains inappropriate or offensive content and cannot be submitted."
                    };
                }
            }
        }

    } catch (error) {

        console.error(
            "AI Toxicity model error:",
            error
        );
    }


    // ======================================
    // ALL VALIDATIONS PASSED
    // ======================================

    return {
        isValid: true
    };

}