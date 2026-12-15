const admin = require("firebase-admin/app");
admin.initializeApp();

const categorizeTask = require("./categorize_task.js");
exports.categorizeTask = categorizeTask.categorizeTask;
const transcribeAudio = require("./transcribe_audio.js");
exports.transcribeAudio = transcribeAudio.transcribeAudio;
const generateInsights = require("./generate_insights.js");
exports.generateInsights = generateInsights.generateInsights;
const askGemini = require("./ask_gemini.js");
exports.askGemini = askGemini.askGemini;
const planTasksByEnergy = require("./plan_tasks_by_energy.js");
exports.planTasksByEnergy = planTasksByEnergy.planTasksByEnergy;
