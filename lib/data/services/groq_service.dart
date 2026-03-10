import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:tarrot_checker/data/models/tarot_card_model.dart';
import 'package:tarrot_checker/data/models/spread_type_model.dart';
import 'package:tarrot_checker/data/services/ai_service.dart';

/// Groq AI implementation of [AiService].
/// Uses the OpenAI-compatible REST API with Llama models.
class GroqService implements AiService {
  static const String _baseUrl = 'https://api.groq.com/openai/v1/chat/completions';
  static const String _model = 'llama-3.3-70b-versatile';

  final String? apiKey;

  GroqService({this.apiKey});

  @override
  bool get isConfigured =>
      apiKey != null && apiKey!.isNotEmpty && apiKey != 'your_api_key_here';

  @override
  AiProvider get provider => AiProvider.groq;

  @override
  Future<String> interpretReading({
    required List<TarotCardModel> drawnCards,
    required SpreadType spreadType,
    required String topic,
    required String locale,
  }) async {
    if (!isConfigured) {
      return notConfiguredMessage(locale, 'Groq');
    }

    final prompt = buildTarotPrompt(
      drawnCards: drawnCards,
      spreadType: spreadType,
      topic: topic,
      locale: locale,
    );

    try {
      final response = await http.post(
        Uri.parse(_baseUrl),
        headers: {
          'Authorization': 'Bearer $apiKey',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'model': _model,
          'messages': [
            {
              'role': 'system',
              'content':
                  'You are an experienced and mystical Tarot card reader. '
                      'Provide insightful, detailed, and engaging readings.',
            },
            {
              'role': 'user',
              'content': prompt,
            },
          ],
          'temperature': 0.8,
          'max_tokens': 2048,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final choices = data['choices'] as List;
        if (choices.isNotEmpty) {
          final message = choices[0]['message'] as Map<String, dynamic>;
          return message['content'] as String? ??
              (locale == 'vi'
                  ? 'Không thể nhận được kết quả. Vui lòng thử lại.'
                  : 'Could not get a reading. Please try again.');
        }
        return locale == 'vi'
            ? 'Không có phản hồi từ Groq.'
            : 'No response from Groq.';
      } else if (response.statusCode == 429) {
        return locale == 'vi'
            ? '⚠️ Đã hết lượt Groq miễn phí. Vui lòng thử lại sau hoặc chuyển sang Gemini.'
            : '⚠️ Groq rate limit reached. Try again later or switch to Gemini.';
      } else {
        return locale == 'vi'
            ? '❌ Lỗi Groq (${response.statusCode}): ${response.body}'
            : '❌ Groq error (${response.statusCode}): ${response.body}';
      }
    } catch (e) {
      return locale == 'vi'
          ? '❌ Lỗi kết nối Groq: ${e.toString()}'
          : '❌ Groq connection error: ${e.toString()}';
    }
  }
}
