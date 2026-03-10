import 'package:flutter/material.dart';
import 'package:tarrot_checker/core/constants/app_colors.dart';
import 'package:tarrot_checker/core/localization/app_localizations.dart';
import 'package:tarrot_checker/data/models/reading_result_model.dart';
import 'package:tarrot_checker/data/models/spread_type_model.dart';
import 'package:tarrot_checker/presentation/widgets/tarot_card_widget.dart';
import 'package:intl/intl.dart';

/// Full-page detail view for a past reading session.
class HistoryDetailScreen extends StatelessWidget {
  final ReadingResultModel reading;
  final String locale;

  const HistoryDetailScreen({
    super.key,
    required this.reading,
    required this.locale,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final positions = reading.spreadType.positionLabels(locale);
    final dateStr =
        DateFormat('dd/MM/yyyy HH:mm').format(reading.timestamp);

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
                        l10n.translate('reading_history'),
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

              // Content
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Topic & metadata
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceCard,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                              color: AppColors.cardBorder, width: 0.5),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.auto_awesome,
                                    color: AppColors.accentGold, size: 18),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    reading.topic,
                                    style: const TextStyle(
                                      color: AppColors.textGold,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Wrap(
                              spacing: 16,
                              children: [
                                Text(
                                  dateStr,
                                  style: const TextStyle(
                                    color: AppColors.textMuted,
                                    fontSize: 13,
                                  ),
                                ),
                                Text(
                                  reading.spreadType.label(locale),
                                  style: const TextStyle(
                                    color: AppColors.accentPurple,
                                    fontSize: 13,
                                  ),
                                ),
                                Text(
                                  '${reading.drawnCards.length} ${l10n.translate('cards')}',
                                  style: const TextStyle(
                                    color: AppColors.textSecondary,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Cards row
                      Text(
                        l10n.translate('cards_drawn'),
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 12),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: List.generate(
                              reading.drawnCards.length, (i) {
                            final card = reading.drawnCards[i];
                            final posLabel = i < positions.length
                                ? positions[i]
                                : '#${i + 1}';
                            return Padding(
                              padding: const EdgeInsets.only(right: 12),
                              child: Column(
                                children: [
                                  Text(
                                    posLabel,
                                    style: const TextStyle(
                                      color: AppColors.textGold,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  TarotCardWidget(
                                    card: card,
                                    showFront: true,
                                    width: 95,
                                    height: 155,
                                  ),
                                  const SizedBox(height: 4),
                                  SizedBox(
                                    width: 95,
                                    child: Text(
                                      card.displayName(locale),
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: card.isReversed
                                            ? AppColors.error
                                            : AppColors.textSecondary,
                                        fontSize: 10,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }),
                        ),
                      ),
                      const SizedBox(height: 24),

                      // AI Reading result
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceCard,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                              color:
                                  AppColors.cardBorder.withValues(alpha: 0.5)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.auto_awesome,
                                    color: AppColors.accentGold, size: 20),
                                const SizedBox(width: 8),
                                Text(
                                  l10n.translate('ai_reading'),
                                  style: const TextStyle(
                                    color: AppColors.textGold,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            const Divider(
                                color: AppColors.cardBorder, height: 24),
                            SelectableText(
                              reading.aiResult,
                              style: const TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 15,
                                height: 1.7,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
