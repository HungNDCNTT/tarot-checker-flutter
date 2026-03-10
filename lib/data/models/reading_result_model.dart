import 'dart:convert';
import 'package:tarrot_checker/data/models/tarot_card_model.dart';
import 'package:tarrot_checker/data/models/spread_type_model.dart';

/// A saved Tarot reading session for history.
class ReadingResultModel {
  final String id;
  final DateTime timestamp;
  final String topic;
  final SpreadType spreadType;
  final List<TarotCardModel> drawnCards;
  final String aiResult;
  final String locale;

  const ReadingResultModel({
    required this.id,
    required this.timestamp,
    required this.topic,
    required this.spreadType,
    required this.drawnCards,
    required this.aiResult,
    required this.locale,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'timestamp': timestamp.toIso8601String(),
        'topic': topic,
        'spreadType': spreadType.index,
        'drawnCards': drawnCards.map((c) => c.toJson()).toList(),
        'aiResult': aiResult,
        'locale': locale,
      };

  factory ReadingResultModel.fromJson(Map<String, dynamic> json) {
    return ReadingResultModel(
      id: json['id'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      topic: json['topic'] as String,
      spreadType: SpreadType.values[json['spreadType'] as int],
      drawnCards: (json['drawnCards'] as List)
          .map((c) => TarotCardModel.fromJson(c as Map<String, dynamic>))
          .toList(),
      aiResult: json['aiResult'] as String,
      locale: json['locale'] as String? ?? 'vi',
    );
  }

  /// Encode for SharedPreferences storage.
  String encode() => jsonEncode(toJson());

  /// Decode from SharedPreferences storage.
  factory ReadingResultModel.decode(String source) {
    return ReadingResultModel.fromJson(
      jsonDecode(source) as Map<String, dynamic>,
    );
  }
}
