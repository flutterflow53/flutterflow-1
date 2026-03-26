const COLOR_MAP = {
  'red': [255, 0, 0],
  'green': [0, 255, 0],
  'blue': [0, 0, 255],
  'yellow': [255, 255, 0],
  'cyan': [0, 255, 255],
  'magenta': [255, 0, 255],
  'white': [255, 255, 255],
  'black': [0, 0, 0],
  'orange': [255, 165, 0],
  'purple': [128, 0, 128],
  'pink': [255, 192, 203],
  'brown': [165, 42, 42],
  'grey': [128, 128, 128],
  'gray': [128, 128, 128],
  'gold': [255, 215, 0],
  'silver': [192, 192, 192],
  'violet': [238, 130, 238],
  'indigo': [75, 0, 130],
  'turquoise': [64, 224, 208],
  'teal': [0, 128, 128],
  'lime': [0, 255, 0],
  'aqua': [0, 255, 255],
  'navy': [0, 0, 128],
  'coral': [255, 127, 80],
  'crimson': [220, 20, 60],
  'khaki': [240, 230, 140],
  'lavender': [230, 230, 250],
  'ivory': [255, 255, 240],
  'beige': [245, 245, 220],
  'olive': [128, 128, 0],
  'maroon': [128, 0, 0],
  'sky blue': [135, 206, 235],
  'royal blue': [65, 105, 225],
  'hot pink': [255, 105, 180],
  'neon green': [57, 255, 20],
  'warm yellow': [255, 223, 0],
};

/**
 * Normalizes RGB values based on modifiers like 'light' or 'dark'.
 * @param {number[]} rgb
 * @param {string} modifier
 * @returns {number[]}
 */
function applyModifier(rgb, modifier) {
  if (modifier === 'light' || modifier === 'pale') {
    return rgb.map(c => Math.min(255, Math.floor(c + (255 - c) * 0.5)));
  } else if (modifier === 'dark' || modifier === 'deep') {
    return rgb.map(c => Math.floor(c * 0.5));
  } else if (modifier === 'bright' || modifier === 'neon') {
    // Already handled some neons in map, but general rule:
    return rgb.map(c => Math.min(255, Math.floor(c * 1.2)));
  }
  return rgb;
}

/**
 * Main function to map text to RGB.
 * @param {string} text
 * @returns {{rgb: number[], name: string} | null}
 */
function textToRgb(text) {
  const normalized = text.toLowerCase().trim();

  // Check exact matches first
  if (COLOR_MAP[normalized]) {
    return { rgb: COLOR_MAP[normalized], name: normalized };
  }

  // Check for modifiers + color combination in text
  const modifiers = ['light', 'dark', 'pale', 'deep', 'bright', 'neon', 'warm'];
  for (const mod of modifiers) {
    if (normalized.includes(mod + ' ')) {
      const parts = normalized.split(mod + ' ');
      const afterMod = parts[1] ? parts[1].split(' ')[0] : '';
      if (COLOR_MAP[afterMod]) {
        return {
          rgb: applyModifier(COLOR_MAP[afterMod], mod),
          name: mod + ' ' + afterMod
        };
      }
    }
  }

  // Fallback: check if any color name is contained in the text
  // Sort by length descending to match more specific colors first (e.g., 'sky blue' before 'blue')
  const colorNames = Object.keys(COLOR_MAP).sort((a, b) => b.length - a.length);
  for (const name of colorNames) {
    if (normalized.includes(name)) {
      return { rgb: COLOR_MAP[name], name };
    }
  }

  return null;
}

module.exports = { textToRgb, COLOR_MAP };
