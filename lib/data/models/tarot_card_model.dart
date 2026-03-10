import 'package:tarrot_checker/core/constants/tarot_cards_data.dart';

/// Represents a single Tarot card in a reading session.
class TarotCardModel {
  final TarotCardData data;
  final bool isReversed;
  final int drawOrder;

  const TarotCardModel({
    required this.data,
    required this.isReversed,
    required this.drawOrder,
  });

  String get id => data.id;
  String get name => data.name;
  String get nameVi => data.nameVi;
  String get assetPath => data.assetPath;
  ArcanaType get arcanaType => data.arcanaType;
  Suit? get suit => data.suit;

  /// Display name with reversed indicator.
  String displayName(String locale) {
    final cardName = locale == 'vi' ? nameVi : name;
    final reversedLabel = locale == 'vi' ? ' (Ngược)' : ' (Reversed)';
    return isReversed ? '$cardName$reversedLabel' : cardName;
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'isReversed': isReversed,
        'drawOrder': drawOrder,
      };

  factory TarotCardModel.fromJson(Map<String, dynamic> json) {
    final cardData = allTarotCards.firstWhere((c) => c.id == json['id']);
    return TarotCardModel(
      data: cardData,
      isReversed: json['isReversed'] as bool,
      drawOrder: json['drawOrder'] as int,
    );
  }
}
