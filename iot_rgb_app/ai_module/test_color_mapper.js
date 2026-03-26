const { textToRgb } = require('./color_mapper');

const testCases = [
  'red',
  'blue',
  'sky blue',
  'neon green',
  'light yellow',
  'dark red',
  'warm yellow',
  'crimson',
  'unknown color',
  'set light to deep blue',
  'make it pale pink'
];

console.log('--- COLOR MAPPING TEST ---');
testCases.forEach(input => {
  const result = textToRgb(input);
  if (result) {
    console.log(`Input: "${input}" => Found: "${result.name}" | RGB: [${result.rgb}]`);
  } else {
    console.log(`Input: "${input}" => No color found.`);
  }
});
