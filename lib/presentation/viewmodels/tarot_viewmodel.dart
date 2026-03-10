import 'dart:async';
import 'package:flutter/material.dart';
import 'package:tarrot_checker/data/models/tarot_card_model.dart';
import 'package:tarrot_checker/data/models/spread_type_model.dart';
import 'package:tarrot_checker/data/models/reading_result_model.dart';
import 'package:tarrot_checker/data/repositories/tarot_repository.dart';
import 'package:tarrot_checker/data/repositories/history_repository.dart';
import 'package:tarrot_checker/data/services/ai_service.dart';

/// States representing the reading flow.
enum ReadingState {
  idle,
  topicSelection,
  shuffling,
  countdown,
  drawing,
  loadingAI,
  result,
}

/// Main ViewModel managing the entire Tarot reading flow.
class TarotViewModel extends ChangeNotifier {
  final TarotRepository _tarotRepo;
  final HistoryRepository _historyRepo;
  final Map<AiProvider, AiService> _aiServices;

  static const int maxCards = 12;
  static const int initialDrawCount = 3;
  static const int countdownDuration = 5;

  /// Currently active AI provider.
  AiProvider _activeProvider = AiProvider.groq;

  TarotViewModel({
    required TarotRepository tarotRepo,
    required HistoryRepository historyRepo,
    required Map<AiProvider, AiService> aiServices,
  })  : _tarotRepo = tarotRepo,
        _historyRepo = historyRepo,
        _aiServices = aiServices;

  // ─── State ──────────────────────────────────────
  ReadingState _state = ReadingState.idle;
  ReadingState get state => _state;

  SpreadType _spreadType = SpreadType.pastPresentFuture;
  SpreadType get spreadType => _spreadType;

  String _topic = '';
  String get topic => _topic;

  List<TarotCardModel> _drawnCards = [];
  List<TarotCardModel> get drawnCards => List.unmodifiable(_drawnCards);

  String _aiResult = '';
  String get aiResult => _aiResult;

  int _countdownSeconds = countdownDuration;
  int get countdownSeconds => _countdownSeconds;

  bool _isLoadingAI = false;
  bool get isLoadingAI => _isLoadingAI;

  Timer? _countdownTimer;

  bool _initialReadingDone = false;
  bool get initialReadingDone => _initialReadingDone;

  int _lastCheckedIndex = 0;

  // ─── AI Provider ────────────────────────────────
  void setActiveProvider(AiProvider provider) {
    _activeProvider = provider;
  }

  AiService get _currentAiService =>
      _aiServices[_activeProvider] ?? _aiServices.values.first;

  // ─── Topic & Spread Selection ───────────────────
  void setTopic(String topic) {
    _topic = topic;
    notifyListeners();
  }

  void setSpreadType(SpreadType type) {
    _spreadType = type;
    notifyListeners();
  }

  void goToTopicSelection() {
    _state = ReadingState.topicSelection;
    notifyListeners();
  }

  // ─── Shuffle ────────────────────────────────────
  void startShuffle() {
    _tarotRepo.shuffleDeck();
    _state = ReadingState.shuffling;
    notifyListeners();

    Future.delayed(const Duration(milliseconds: 3500), () {
      startCountdown();
    });
  }

  // ─── Countdown ──────────────────────────────────
  void startCountdown() {
    _countdownSeconds = countdownDuration;
    _state = ReadingState.countdown;
    notifyListeners();

    _countdownTimer?.cancel();
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _countdownSeconds--;
      notifyListeners();

      if (_countdownSeconds <= 0) {
        timer.cancel();
        _state = ReadingState.drawing;
        notifyListeners();
      }
    });
  }

  // ─── Draw Cards ─────────────────────────────────
  void drawCard() {
    if (_drawnCards.length >= maxCards) return;

    final card = _tarotRepo.drawCard(_drawnCards.length + 1);
    if (card == null) return;

    _drawnCards.add(card);
    notifyListeners();

    if (_drawnCards.length == initialDrawCount && !_initialReadingDone) {
      getAIReading();
    }
  }

  void drawMoreCard() {
    if (_drawnCards.length >= maxCards) return;
    if (!_initialReadingDone) return;

    final card = _tarotRepo.drawCard(_drawnCards.length + 1);
    if (card == null) return;

    _drawnCards.add(card);
    notifyListeners();
  }

  bool get canDrawMore => _drawnCards.length < maxCards && _initialReadingDone;

  // ─── AI Reading ─────────────────────────────────
  Future<void> getAIReading({String? locale}) async {
    _isLoadingAI = true;
    _state = ReadingState.loadingAI;
    notifyListeners();

    final effectiveLocale = locale ?? 'vi';

    _aiResult = await _currentAiService.interpretReading(
      drawnCards: _drawnCards,
      spreadType: _spreadType,
      topic: _topic,
      locale: effectiveLocale,
    );

    _isLoadingAI = false;
    _initialReadingDone = true;
    _lastCheckedIndex = _drawnCards.length;
    _state = ReadingState.result;
    notifyListeners();

    await _saveToHistory(effectiveLocale);
  }

  Future<void> checkAllCards({String? locale}) async {
    await getAIReading(locale: locale);
  }

  bool get hasNewCardsToCheck =>
      _drawnCards.length > _lastCheckedIndex && _initialReadingDone;

  // ─── Reset ──────────────────────────────────────
  void reset() {
    _countdownTimer?.cancel();
    _drawnCards = [];
    _aiResult = '';
    _initialReadingDone = false;
    _lastCheckedIndex = 0;
    _countdownSeconds = countdownDuration;
    _state = ReadingState.idle;
    _topic = '';
    _spreadType = SpreadType.pastPresentFuture;
    notifyListeners();
  }

  // ─── History ────────────────────────────────────
  Future<void> _saveToHistory(String locale) async {
    final reading = ReadingResultModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      timestamp: DateTime.now(),
      topic: _topic,
      spreadType: _spreadType,
      drawnCards: List.from(_drawnCards),
      aiResult: _aiResult,
      locale: locale,
    );
    await _historyRepo.saveReading(reading);
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    super.dispose();
  }
}
