const ColorExtractionService = require('./nlp_service');

const inputs = [
  "Can you set the light to light blue please",
  "I want dark green color",
  "warm yellow",
  "turn it to neon green now",
  "something like crimson",
  "make it deep purple"
];

console.log("--- NLP SERVICE TEST ---");
inputs.forEach(input => {
  const result = ColorExtractionService.extractColor(input);
  if (result) {
    console.log(`Input: "${input}"\n  -> Extracted: "${result.name}" | RGB: [${result.rgb}]\n`);
  } else {
    console.log(`Input: "${input}"\n  -> No color found.\n`);
  }
});
