import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tarrot_checker/core/constants/app_colors.dart';
import 'package:tarrot_checker/core/localization/app_localizations.dart';
import 'package:tarrot_checker/data/services/ai_service.dart';
import 'package:tarrot_checker/presentation/viewmodels/settings_viewmodel.dart';
import 'package:tarrot_checker/presentation/viewmodels/tarot_viewmodel.dart';

/// Settings screen for language switching, AI provider selection, and app info.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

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
                        l10n.translate('settings'),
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
                child: ListView(
                  padding: const EdgeInsets.all(24),
                  children: [
                    // ─── AI Provider Section ──────────────
                    _buildSectionTitle(l10n.translate('ai_provider')),
                    const SizedBox(height: 12),
                    Consumer<SettingsViewModel>(
                      builder: (context, settings, _) {
                        return Container(
                          decoration: BoxDecoration(
                            color: AppColors.surfaceCard,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                                color: AppColors.cardBorder, width: 0.5),
                          ),
                          child: Column(
                            children: [
                              _buildProviderOption(
                                context: context,
                                label: 'Groq (Llama 3.3)',
                                subtitle: l10n.translate('groq_desc'),
                                isSelected: settings.isGroq,
                                onTap: () {
                                  settings.setAiProvider(AiProvider.groq);
                                  context
                                      .read<TarotViewModel>()
                                      .setActiveProvider(AiProvider.groq);
                                },
                              ),
                              Divider(
                                color:
                                    AppColors.cardBorder.withValues(alpha: 0.3),
                                height: 1,
                              ),
                              _buildProviderOption(
                                context: context,
                                label: 'Google Gemini',
                                subtitle: l10n.translate('gemini_desc'),
                                isSelected: settings.isGemini,
                                onTap: () {
                                  settings.setAiProvider(AiProvider.gemini);
                                  context
                                      .read<TarotViewModel>()
                                      .setActiveProvider(AiProvider.gemini);
                                },
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 32),

                    // ─── Language Section ──────────────────
                    _buildSectionTitle(l10n.translate('language')),
                    const SizedBox(height: 12),
                    Consumer<SettingsViewModel>(
                      builder: (context, settings, _) {
                        return Container(
                          decoration: BoxDecoration(
                            color: AppColors.surfaceCard,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                                color: AppColors.cardBorder, width: 0.5),
                          ),
                          child: Column(
                            children: [
                              _buildLanguageOption(
                                context: context,
                                label: '🇻🇳  ${l10n.translate('vietnamese')}',
                                isSelected: settings.isVietnamese,
                                onTap: () =>
                                    settings.setLocale(const Locale('vi')),
                              ),
                              Divider(
                                color:
                                    AppColors.cardBorder.withValues(alpha: 0.3),
                                height: 1,
                              ),
                              _buildLanguageOption(
                                context: context,
                                label: '🇺🇸  ${l10n.translate('english')}',
                                isSelected: !settings.isVietnamese,
                                onTap: () =>
                                    settings.setLocale(const Locale('en')),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 32),

                    // ─── About Section ────────────────────
                    _buildSectionTitle(l10n.translate('about')),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceCard,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                            color: AppColors.cardBorder, width: 0.5),
                      ),
                      child: Column(
                        children: [
                          const Icon(
                            Icons.remove_red_eye_outlined,
                            color: AppColors.accentGold,
                            size: 40,
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'Tarot Checker',
                            style: TextStyle(
                              color: AppColors.textGold,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.5,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'v1.0.0',
                            style: TextStyle(
                              color: AppColors.textMuted,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            l10n.translate('about_desc'),
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 14,
                              height: 1.6,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: AppColors.textPrimary,
        fontSize: 16,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.5,
      ),
    );
  }

  Widget _buildProviderOption({
    required BuildContext context,
    required String label,
    required String subtitle,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: TextStyle(
                        color: isSelected
                            ? AppColors.textGold
                            : AppColors.textSecondary,
                        fontSize: 16,
                        fontWeight:
                            isSelected ? FontWeight.w600 : FontWeight.normal,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: AppColors.textMuted,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              if (isSelected)
                const Icon(
                  Icons.check_circle,
                  color: AppColors.accentGold,
                  size: 22,
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLanguageOption({
    required BuildContext context,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Row(
            children: [
              Text(
                label,
                style: TextStyle(
                  color:
                      isSelected ? AppColors.textGold : AppColors.textSecondary,
                  fontSize: 16,
                  fontWeight:
                      isSelected ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
              const Spacer(),
              if (isSelected)
                const Icon(
                  Icons.check_circle,
                  color: AppColors.accentGold,
                  size: 22,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
