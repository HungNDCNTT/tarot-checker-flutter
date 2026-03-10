import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:tarrot_checker/data/models/tarot_card_model.dart';
import 'package:tarrot_checker/data/models/spread_type_model.dart';
import 'package:tarrot_checker/data/services/ai_service.dart';

/// Google Gemini AI implementation of [AiService].
class GeminiService implements AiService {
  GenerativeModel? _model;
  final String? apiKey;

  GeminiService({this.apiKey}) {
    if (apiKey != null && apiKey!.isNotEmpty && apiKey != 'your_api_key_here') {
      _model = GenerativeModel(
        model: 'gemini-2.5-flash',
        apiKey: apiKey!,
      );
    }
  }

  @override
  bool get isConfigured => _model != null;

  @override
  AiProvider get provider => AiProvider.gemini;

  @override
  Future<String> interpretReading({
    required List<TarotCardModel> drawnCards,
    required SpreadType spreadType,
    required String topic,
    required String locale,
  }) async {
    if (!isConfigured) {
      return notConfiguredMessage(locale, 'Gemini');
    }

    final prompt = buildTarotPrompt(
      drawnCards: drawnCards,
      spreadType: spreadType,
      topic: topic,
      locale: locale,
    );

    try {
      final response = await _model!.generateContent([Content.text(prompt)]);
      return response.text ??
          (locale == 'vi'
              ? 'Không thể nhận được kết quả. Vui lòng thử lại.'
              : 'Could not get a reading. Please try again.');
    } catch (e) {
      if (e.toString().contains('quota') || e.toString().contains('429')) {
        return locale == 'vi'
            ? '⚠️ Đã hết lượt Gemini miễn phí trong ngày. Vui lòng thử lại vào ngày mai hoặc chuyển sang Groq.'
            : '⚠️ Gemini free quota exceeded. Try again tomorrow or switch to Groq.';
      }
      return locale == 'vi'
          ? '❌ Lỗi kết nối Gemini: ${e.toString()}'
          : '❌ Gemini connection error: ${e.toString()}';
    }
  }
}
