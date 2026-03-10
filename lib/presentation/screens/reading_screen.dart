import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tarrot_checker/core/constants/app_colors.dart';
import 'package:tarrot_checker/core/localization/app_localizations.dart';
import 'package:tarrot_checker/data/models/spread_type_model.dart';
import 'package:tarrot_checker/presentation/viewmodels/tarot_viewmodel.dart';
import 'package:tarrot_checker/presentation/viewmodels/settings_viewmodel.dart';
import 'package:tarrot_checker/presentation/viewmodels/history_viewmodel.dart';
import 'package:tarrot_checker/presentation/widgets/tarot_card_widget.dart';
import 'package:tarrot_checker/presentation/widgets/shuffle_animation.dart';
import 'package:tarrot_checker/presentation/widgets/countdown_widget.dart';
import 'package:tarrot_checker/presentation/widgets/mystic_button.dart';

/// Main reading screen handling the full Tarot reading flow.
class ReadingScreen extends StatelessWidget {
  const ReadingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.mysticalGradient),
        child: SafeArea(
          child: Consumer<TarotViewModel>(
            builder: (context, vm, _) {
              return Column(
                children: [
                  // App bar
                  _buildAppBar(context, l10n),

                  // Main content based on state
                  Expanded(
                    child: _buildContent(context, vm, l10n),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context, AppLocalizations l10n) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          IconButton(
            icon:
                const Icon(Icons.arrow_back_ios, color: AppColors.textGold),
            onPressed: () => Navigator.pop(context),
          ),
          const Expanded(
            child: Text(
              '🔮 Tarot Reading',
              textAlign: TextAlign.center,
              style: TextStyle(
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
    );
  }

  Widget _buildContent(
      BuildContext context, TarotViewModel vm, AppLocalizations l10n) {
    switch (vm.state) {
      case ReadingState.shuffling:
        return _buildShufflingView(l10n);
      case ReadingState.countdown:
        return _buildCountdownView(vm, l10n);
      case ReadingState.drawing:
        return _buildDrawingView(context, vm, l10n);
      case ReadingState.loadingAI:
        return _buildLoadingView(context, vm, l10n);
      case ReadingState.result:
        return _buildResultView(context, vm, l10n);
      default:
        return _buildShufflingView(l10n);
    }
  }

  // ─── Shuffling ────────────────────────────
  Widget _buildShufflingView(AppLocalizations l10n) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const ShuffleAnimation(),
          const SizedBox(height: 32),
          Text(
            l10n.translate('shuffling'),
            style: const TextStyle(
              color: AppColors.textGold,
              fontSize: 18,
              fontWeight: FontWeight.w500,
              letterSpacing: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  // ─── Countdown ────────────────────────────
  Widget _buildCountdownView(TarotViewModel vm, AppLocalizations l10n) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: CountdownWidget(
          seconds: vm.countdownSeconds,
          totalSeconds: TarotViewModel.countdownDuration,
          message: l10n.translate('think_message'),
        ),
      ),
    );
  }

  // ─── Drawing Cards ────────────────────────
  Widget _buildDrawingView(
      BuildContext context, TarotViewModel vm, AppLocalizations l10n) {
    final locale = context.read<SettingsViewModel>().languageCode;
    final positions = vm.spreadType.positionLabels(locale);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Instruction
          Text(
            l10n.translate('tap_to_draw'),
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 8),

          // Card count
          Text(
            '${vm.drawnCards.length} / ${TarotViewModel.initialDrawCount}',
            style: const TextStyle(
              color: AppColors.textGold,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 24),

          // Deck to tap
          if (vm.drawnCards.length < TarotViewModel.initialDrawCount)
            GestureDetector(
              onTap: () => vm.drawCard(),
              child: TarotCardWidget(
                width: 150,
                height: 240,
                showFront: false,
              ),
            ),
          const SizedBox(height: 32),

          // Drawn cards
          if (vm.drawnCards.isNotEmpty) ...[
            Text(
              l10n.translate('cards_drawn'),
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              alignment: WrapAlignment.center,
              children: List.generate(vm.drawnCards.length, (i) {
                final card = vm.drawnCards[i];
                final posLabel = i < positions.length
                    ? positions[i]
                    : '#${i + 1}';
                return Column(
                  children: [
                    Text(
                      posLabel,
                      style: const TextStyle(
                        color: AppColors.textGold,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    TarotCardWidget(
                      card: card,
                      showFront: true,
                      width: 120,
                      height: 195,
                    ),
                    const SizedBox(height: 4),
                    SizedBox(
                      width: 120,
                      child: Text(
                        card.displayName(locale),
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 10,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                );
              }),
            ),
          ],
        ],
      ),
    );
  }

  // ─── Loading AI ───────────────────────────
  Widget _buildLoadingView(
      BuildContext context, TarotViewModel vm, AppLocalizations l10n) {
    final locale = context.read<SettingsViewModel>().languageCode;
    final positions = vm.spreadType.positionLabels(locale);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Show drawn cards
          _buildDrawnCardsRow(vm, locale, positions),
          const SizedBox(height: 32),

          // Loading indicator
          const CircularProgressIndicator(
            color: AppColors.accentGold,
            strokeWidth: 2,
          ),
          const SizedBox(height: 16),
          Text(
            l10n.translate('loading_ai'),
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 16,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }

  // ─── Result ───────────────────────────────
  Widget _buildResultView(
      BuildContext context, TarotViewModel vm, AppLocalizations l10n) {
    final locale = context.read<SettingsViewModel>().languageCode;
    final positions = vm.spreadType.positionLabels(locale);

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Drawn cards
                _buildDrawnCardsRow(vm, locale, positions),
                const SizedBox(height: 24),

                // AI Result
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceCard,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                        color: AppColors.cardBorder.withValues(alpha: 0.5)),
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
                      const Divider(color: AppColors.cardBorder, height: 24),
                      SelectableText(
                        vm.aiResult,
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 15,
                          height: 1.7,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        // Action buttons
        _buildActionButtons(context, vm, l10n),
      ],
    );
  }

  Widget _buildDrawnCardsRow(
      TarotViewModel vm, String locale, List<String> positions) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(vm.drawnCards.length, (i) {
          final card = vm.drawnCards[i];
          final posLabel = i < positions.length
              ? positions[i]
              : '#${i + 1}';
          return Padding(
            padding: const EdgeInsets.only(right: 10),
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
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 9,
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
    );
  }

  Widget _buildActionButtons(
      BuildContext context, TarotViewModel vm, AppLocalizations l10n) {
    final locale = context.read<SettingsViewModel>().languageCode;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.surfaceDark.withValues(alpha: 0.9),
        border: const Border(
          top: BorderSide(color: AppColors.cardBorder, width: 0.5),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          children: [
            // Card count
            if (vm.drawnCards.length < TarotViewModel.maxCards)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(
                  '${vm.drawnCards.length} / ${TarotViewModel.maxCards} ${l10n.translate('cards')}',
                  style: const TextStyle(
                    color: AppColors.textMuted,
                    fontSize: 12,
                  ),
                ),
              ),
            if (vm.drawnCards.length >= TarotViewModel.maxCards)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(
                  l10n.translate('max_cards_reached'),
                  style: const TextStyle(
                    color: AppColors.warning,
                    fontSize: 12,
                  ),
                ),
              ),

            Row(
              children: [
                // Draw more button
                if (vm.canDrawMore)
                  Expanded(
                    child: MysticButton(
                      label: l10n.translate('draw_more'),
                      icon: Icons.add_circle_outline,
                      isPrimary: true,
                      isFullWidth: true,
                      onPressed: () => vm.drawMoreCard(),
                    ),
                  ),
                if (vm.canDrawMore) const SizedBox(width: 8),

                // Check button
                if (vm.hasNewCardsToCheck)
                  Expanded(
                    child: MysticButton(
                      label: l10n.translate('check_reading'),
                      icon: Icons.visibility,
                      isPrimary: true,
                      isFullWidth: true,
                      onPressed: () => vm.checkAllCards(locale: locale),
                    ),
                  ),
                if (vm.hasNewCardsToCheck) const SizedBox(width: 8),

                // Reset button
                Expanded(
                  child: MysticButton(
                    label: l10n.translate('reset'),
                    icon: Icons.refresh,
                    isPrimary: false,
                    isFullWidth: true,
                    onPressed: () {
                      vm.reset();
                      // Refresh history
                      context.read<HistoryViewModel>().loadHistory();
                      Navigator.popUntil(context, (route) => route.isFirst);
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
