import { readdirSync, readFileSync, writeFileSync } from "node:fs";
const files = readdirSync("docs").filter((f) => f.endsWith(".md")).sort();
const notes = files.map((f) => ({ body: readFileSync(`docs/${f}`, "utf8").trim() }));
const { questions } = JSON.parse(readFileSync("scripts/questions.json", "utf8"));
writeFileSync("eval/ask.json", JSON.stringify({ notes, questions }, null, 2) + "\n");
console.log(`built eval/ask.json: ${notes.length} notes, ${questions.length} questions`);
