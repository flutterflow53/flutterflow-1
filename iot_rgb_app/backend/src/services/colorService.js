const ColorExtractionService = require('../../../ai_module/nlp_service');

class ColorService {
  constructor() {
    this.history = [];
  }

  processVoiceCommand(text) {
    const result = ColorExtractionService.extractColor(text);
    if (result) {
      this.history.push({
        timestamp: new Date(),
        command: text,
        color: result.name,
        rgb: result.rgb
      });
      // Keep only last 20
      if (this.history.length > 20) this.history.shift();
    }
    return result;
  }

  getHistory() {
    return this.history;
  }
}

module.exports = new ColorService();
