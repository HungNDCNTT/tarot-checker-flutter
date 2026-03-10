import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tarrot_checker/core/constants/app_colors.dart';
import 'package:tarrot_checker/core/localization/app_localizations.dart';
import 'package:tarrot_checker/data/models/spread_type_model.dart';
import 'package:tarrot_checker/presentation/viewmodels/history_viewmodel.dart';
import 'package:tarrot_checker/presentation/viewmodels/settings_viewmodel.dart';
import 'package:tarrot_checker/presentation/screens/history_detail_screen.dart';
import 'package:intl/intl.dart';

/// Screen displaying the 5 most recent reading sessions.
class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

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
                    Consumer<HistoryViewModel>(
                      builder: (context, historyVm, _) {
                        if (historyVm.isEmpty) {
                          return const SizedBox(width: 48);
                        }
                        return IconButton(
                          icon: const Icon(Icons.delete_sweep,
                              color: AppColors.error, size: 22),
                          tooltip: l10n.translate('clear_history'),
                          onPressed: () =>
                              _showClearDialog(context, historyVm, l10n),
                        );
                      },
                    ),
                  ],
                ),
              ),

              // History list
              Expanded(
                child: Consumer<HistoryViewModel>(
                  builder: (context, historyVm, _) {
                    if (historyVm.isEmpty) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.history,
                              color:
                                  AppColors.textMuted.withValues(alpha: 0.3),
                              size: 64,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              l10n.translate('no_history'),
                              style: const TextStyle(
                                color: AppColors.textMuted,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      );
                    }

                    final locale =
                        context.watch<SettingsViewModel>().languageCode;

                    return ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: historyVm.readings.length,
                      itemBuilder: (context, index) {
                        final reading = historyVm.readings[index];
                        final dateStr = DateFormat('dd/MM/yyyy HH:mm')
                            .format(reading.timestamp);

                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          decoration: BoxDecoration(
                            color: AppColors.surfaceCard,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                                color: AppColors.cardBorder, width: 0.5),
                          ),
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(16),
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => HistoryDetailScreen(
                                      reading: reading,
                                      locale: locale,
                                    ),
                                  ),
                                );
                              },
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              const Icon(Icons.auto_awesome,
                                                  color: AppColors.accentGold,
                                                  size: 16),
                                              const SizedBox(width: 8),
                                              Expanded(
                                                child: Text(
                                                  reading.topic,
                                                  style: const TextStyle(
                                                    color:
                                                        AppColors.textPrimary,
                                                    fontSize: 15,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 6),
                                          Row(
                                            children: [
                                              Text(
                                                dateStr,
                                                style: const TextStyle(
                                                  color: AppColors.textMuted,
                                                  fontSize: 12,
                                                ),
                                              ),
                                              const SizedBox(width: 12),
                                              Text(
                                                '${reading.drawnCards.length} ${l10n.translate('cards')}',
                                                style: const TextStyle(
                                                  color:
                                                      AppColors.textSecondary,
                                                  fontSize: 12,
                                                ),
                                              ),
                                              const SizedBox(width: 12),
                                              Text(
                                                reading.spreadType
                                                    .label(locale),
                                                style: const TextStyle(
                                                  color:
                                                      AppColors.accentPurple,
                                                  fontSize: 11,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    const Icon(
                                      Icons.chevron_right,
                                      color: AppColors.textMuted,
                                      size: 24,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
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

  void _showClearDialog(
      BuildContext context, HistoryViewModel historyVm, AppLocalizations l10n) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surfaceCard,
        title: Text(
          l10n.translate('clear_history'),
          style: const TextStyle(color: AppColors.textPrimary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              historyVm.clearHistory();
              Navigator.pop(ctx);
            },
            child: const Text('Clear',
                style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );
  }
}
