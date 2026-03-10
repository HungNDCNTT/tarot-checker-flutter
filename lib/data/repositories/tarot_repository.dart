import 'dart:math';
import 'package:tarrot_checker/core/constants/tarot_cards_data.dart';
import 'package:tarrot_checker/data/models/tarot_card_model.dart';

/// Repository for Tarot deck operations: shuffling, drawing cards.
class TarotRepository {
  final Random _random = Random();
  List<TarotCardData> _deck = [];
  int _drawIndex = 0;

  TarotRepository() {
    resetDeck();
  }

  /// Shuffle the deck — creates a new randomized order of all 78 cards.
  void shuffleDeck() {
    _deck = List<TarotCardData>.from(allTarotCards);
    _deck.shuffle(_random);
    _drawIndex = 0;
  }

  /// Reset the deck (same as shuffleDeck).
  void resetDeck() {
    shuffleDeck();
  }

  /// Draw the next card from the shuffled deck.
  /// Returns null if deck is exhausted (shouldn't happen with 78 cards & max 12 draws).
  /// [drawOrder] — the order in which this card is drawn (1-based).
  TarotCardModel? drawCard(int drawOrder) {
    if (_drawIndex >= _deck.length) return null;

    final cardData = _deck[_drawIndex];
    _drawIndex++;

    // 30% chance of being reversed
    final isReversed = _random.nextDouble() < 0.3;

    return TarotCardModel(
      data: cardData,
      isReversed: isReversed,
      drawOrder: drawOrder,
    );
  }

  /// Number of cards remaining in the deck.
  int get remainingCards => _deck.length - _drawIndex;

  /// Whether the deck has cards left to draw.
  bool get canDraw => _drawIndex < _deck.length;
}
