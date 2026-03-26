const { textToRgb } = require('./color_mapper');

/**
 * Service to handle processing of voice transcription.
 */
class ColorExtractionService {
  /**
   * Processes a voice string to extract color information.
   * @param {string} voiceInput
   * @returns {{rgb: number[], name: string, original: string} | null}
   */
  static extractColor(voiceInput) {
    if (!voiceInput || typeof voiceInput !== 'string') {
      return null;
    }

    const result = textToRgb(voiceInput);

    if (result) {
      return {
        ...result,
        original: voiceInput
      };
    }

    return null;
  }
}

module.exports = ColorExtractionService;
