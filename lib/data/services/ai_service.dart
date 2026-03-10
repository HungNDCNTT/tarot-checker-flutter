import 'package:tarrot_checker/data/models/tarot_card_model.dart';
import 'package:tarrot_checker/data/models/spread_type_model.dart';

/// AI provider type enum.
enum AiProvider { gemini, groq }

/// Abstract interface for AI reading interpretation services.
abstract class AiService {
  /// Whether the service has a valid API key configured.
  bool get isConfigured;

  /// The provider type of this service.
  AiProvider get provider;

  /// Generate a Tarot reading interpretation.
  Future<String> interpretReading({
    required List<TarotCardModel> drawnCards,
    required SpreadType spreadType,
    required String topic,
    required String locale,
  });
}

/// Builds the shared Tarot-specific prompt used by all AI providers.
String buildTarotPrompt({
  required List<TarotCardModel> drawnCards,
  required SpreadType spreadType,
  required String topic,
  required String locale,
}) {
  final language = locale == 'vi' ? 'Vietnamese' : 'English';
  final spreadLabel = spreadType.label('en');
  final positions = spreadType.positionLabels('en');

  final cardDescriptions = StringBuffer();
  for (int i = 0; i < drawnCards.length; i++) {
    final card = drawnCards[i];
    final position = i < positions.length
        ? positions[i]
        : 'Additional Card #${i + 1 - positions.length}';
    final orientation = card.isReversed ? 'Reversed' : 'Upright';
    cardDescriptions.writeln(
      'Card ${i + 1} (Draw order: ${card.drawOrder}) — Position: $position — '
      '${card.name} ($orientation)',
    );
  }

  return '''
You are an experienced Tarot reader with deep knowledge of all 78 Tarot cards (Major and Minor Arcana). 
Provide a detailed and insightful Tarot reading interpretation.

IMPORTANT: Respond entirely in $language.

**Spread Type:** $spreadLabel
**Topic/Question:** $topic
**Cards Drawn (in order):**
$cardDescriptions

Please provide:
1. **Individual Card Interpretation**: For each card, explain its meaning in its position (upright or reversed) and how it relates to the position in the spread and the topic.
2. **Overall Reading**: Synthesize all cards together to provide a comprehensive interpretation addressing the topic.
3. **Advice**: Based on the reading, provide practical and spiritual advice.
${drawnCards.length > 3 ? '4. **Additional Cards Analysis**: The extra cards drawn beyond the initial 3 provide deeper insight. Analyze how they modify or enhance the core reading.' : ''}

Use mystical and engaging language while being clear and helpful. Use emojis sparingly for visual appeal (✨🌙⭐🔮).
''';
}

/// Returns a localized "not configured" message.
String notConfiguredMessage(String locale, String providerName) {
  return locale == 'vi'
      ? '⚠️ Chưa cấu hình API Key cho $providerName. Vui lòng thêm key vào file .env'
      : '⚠️ API Key not configured for $providerName. Please add your key to the .env file';
}
