import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tarrot_checker/core/constants/app_colors.dart';
import 'package:tarrot_checker/core/localization/app_localizations.dart';
import 'package:tarrot_checker/data/models/spread_type_model.dart';
import 'package:tarrot_checker/presentation/viewmodels/tarot_viewmodel.dart';
import 'package:tarrot_checker/presentation/viewmodels/settings_viewmodel.dart';
import 'package:tarrot_checker/presentation/screens/reading_screen.dart';
import 'package:tarrot_checker/presentation/widgets/topic_chip_widget.dart';
import 'package:tarrot_checker/presentation/widgets/mystic_button.dart';

/// Screen for selecting topic, custom question, and spread type.
class TopicSelectionScreen extends StatefulWidget {
  const TopicSelectionScreen({super.key});

  @override
  State<TopicSelectionScreen> createState() => _TopicSelectionScreenState();
}

class _TopicSelectionScreenState extends State<TopicSelectionScreen> {
  final TextEditingController _topicController = TextEditingController();
  String? _selectedSuggestion;
  SpreadType _selectedSpread = SpreadType.pastPresentFuture;
  bool _isTyping = false;

  final List<String> _topicKeysEn = [
    'topic_love',
    'topic_career',
    'topic_finance',
    'topic_education',
    'topic_health',
    'topic_general',
  ];

  @override
  void dispose() {
    _topicController.dispose();
    super.dispose();
  }

  String _getTopicText(AppLocalizations l10n) {
    if (_topicController.text.isNotEmpty) {
      return _topicController.text;
    }
    if (_selectedSuggestion != null) {
      return l10n.translate(_selectedSuggestion!);
    }
    return '';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale =
        context.watch<SettingsViewModel>().languageCode;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.mysticalGradient),
        child: SafeArea(
          child: Column(
            children: [
              // App bar
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back_ios,
                          color: AppColors.textGold),
                      onPressed: () => Navigator.pop(context),
                    ),
                    Expanded(
                      child: Text(
                        l10n.translate('choose_topic'),
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: AppColors.textGold,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.5,
                        ),
                      ),
                    ),
                    const SizedBox(width: 48),
                  ],
                ),
              ),

              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Topic input
                      Text(
                        l10n.translate('choose_topic'),
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 12),

                      TextField(
                        controller: _topicController,
                        style: const TextStyle(color: AppColors.textPrimary),
                        decoration: InputDecoration(
                          hintText: l10n.translate('enter_topic_hint'),
                          prefixIcon: const Icon(Icons.edit,
                              color: AppColors.textMuted, size: 20),
                          suffixIcon: _topicController.text.isNotEmpty
                              ? IconButton(
                                  icon: const Icon(Icons.clear,
                                      color: AppColors.textMuted, size: 20),
                                  onPressed: () {
                                    _topicController.clear();
                                    setState(() {
                                      _isTyping = false;
                                      _selectedSuggestion = null;
                                    });
                                  },
                                )
                              : null,
                        ),
                        onChanged: (value) {
                          setState(() {
                            _isTyping = value.isNotEmpty;
                            if (_isTyping) _selectedSuggestion = null;
                          });
                        },
                      ),
                      const SizedBox(height: 16),

                      // Topic suggestions (hidden when user is typing)
                      if (!_isTyping) ...[
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: _topicKeysEn.map((key) {
                            return TopicChipWidget(
                              label: l10n.translate(key),
                              isSelected: _selectedSuggestion == key,
                              onTap: () {
                                setState(() {
                                  _selectedSuggestion = key;
                                  _topicController.clear();
                                });
                              },
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 32),
                      ],

                      // Spread type selection
                      Text(
                        l10n.translate('choose_spread'),
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 12),

                      ...SpreadType.values.map((spread) {
                        final isSelected = _selectedSpread == spread;
                        return GestureDetector(
                          onTap: () =>
                              setState(() => _selectedSpread = spread),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            margin: const EdgeInsets.only(bottom: 12),
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              color: isSelected
                                  ? AppColors.chipSelected
                                  : AppColors.surfaceCard,
                              border: Border.all(
                                color: isSelected
                                    ? AppColors.accentPurple
                                    : AppColors.cardBorder,
                                width: isSelected ? 1.5 : 0.5,
                              ),
                              boxShadow: isSelected
                                  ? [
                                      BoxShadow(
                                        color: AppColors.primaryPurple
                                            .withValues(alpha: 0.3),
                                        blurRadius: 12,
                                      ),
                                    ]
                                  : null,
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  isSelected
                                      ? Icons.radio_button_checked
                                      : Icons.radio_button_unchecked,
                                  color: isSelected
                                      ? AppColors.accentGold
                                      : AppColors.textMuted,
                                  size: 22,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        spread.label(locale),
                                        style: TextStyle(
                                          color: isSelected
                                              ? AppColors.textGold
                                              : AppColors.textPrimary,
                                          fontSize: 15,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        spread.description(locale),
                                        style: const TextStyle(
                                          color: AppColors.textMuted,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),

              // Continue button
              Padding(
                padding: const EdgeInsets.all(24),
                child: MysticButton(
                  label: l10n.translate('continue_btn'),
                  icon: Icons.arrow_forward,
                  isFullWidth: true,
                  onPressed: _getTopicText(l10n).isEmpty
                      ? null
                      : () {
                          final vm = context.read<TarotViewModel>();
                          vm.setTopic(_getTopicText(l10n));
                          vm.setSpreadType(_selectedSpread);
                          vm.startShuffle();

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const ReadingScreen(),
                            ),
                          );
                        },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
