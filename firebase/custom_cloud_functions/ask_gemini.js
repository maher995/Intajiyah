// Firebase Cloud Function: askGemini (2nd generation)
// Keep GEMINI_API_KEY in Google Cloud Secret Manager, not in FlutterFlow.
const { onCall, HttpsError } = require("firebase-functions/v2/https");
const { defineSecret } = require("firebase-functions/params");

const geminiKey = defineSecret("GEMINI_API_KEY");
const MODEL = "gemini-3.8-flash"; // Official Gemini API model ID

const SYSTEM =
  "You are Intajiyah, a concise, helpful productivity coach. " +
  "Answer the user's actual question rather than repeating generic advice. " +
  "Use the provided productivity data only when relevant. " +
  "Use **bold** for key points and • for bullets. " +
  "Do not use tables.";

exports.askGemini = onCall(
  { secrets: [geminiKey], timeoutSeconds: 45, maxInstances: 10 },
  async (request) => {
    if (!request.auth) {
      throw new HttpsError("unauthenticated", "Sign in required.");
    }

    const { context = "", contents } = request.data || {};
    if (
      !Array.isArray(contents) ||
      contents.length === 0 ||
      contents.length > 30
    ) {
      throw new HttpsError("invalid-argument", "Invalid chat history.");
    }

    // Allow only standard Gemini text conversation turns.
    const validContents = contents.every(
      (item) =>
        item &&
        (item.role === "user" || item.role === "model") &&
        Array.isArray(item.parts) &&
        item.parts.length > 0 &&
        item.parts.every(
          (part) =>
            part && typeof part.text === "string" && part.text.length <= 12000,
        ),
    );
    if (!validContents) {
      throw new HttpsError("invalid-argument", "Invalid message format.");
    }

    try {
      const response = await fetch(
        `https://generativelanguage.googleapis.com/v1beta/models/${MODEL}:generateContent`,
        {
          method: "POST",
          headers: {
            "Content-Type": "application/json",
            "x-goog-api-key": geminiKey.value(),
          },
          body: JSON.stringify({
            systemInstruction: {
              parts: [
                {
                  text: `${SYSTEM}\nUser data: ${String(context).slice(0, 1000)}`,
                },
              ],
            },
            contents,
            generationConfig: {
              thinkingConfig: {
                thinkingLevel: "LOW",
              },
            },
          }),
        },
      );

      if (!response.ok) {
        // Details stay in server logs. The app receives the HTTP status only.
        const details = await response.text();
        console.error("Gemini API failed:", response.status, details);
        throw new HttpsError("internal", `Gemini API HTTP ${response.status}`);
      }

      const data = await response.json();
      const parts = data.candidates?.[0]?.content?.parts ?? [];
      const message = parts
        .map((part) => (typeof part.text === "string" ? part.text : ""))
        .join("")
        .trim();
      if (!message) {
        console.error(
          "Gemini returned no text:",
          JSON.stringify(data).slice(0, 2000),
        );
        throw new HttpsError("internal", "Gemini returned an empty response.");
      }
      return { text: message };
    } catch (error) {
      if (error instanceof HttpsError) throw error;
      console.error("Unexpected askGemini failure:", error);
      throw new HttpsError("internal", "Gemini request failed.");
    }
  },
);
