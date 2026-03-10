import 'package:flutter/material.dart';
import 'package:tarrot_checker/core/constants/app_colors.dart';

/// Circular countdown timer widget with animated progress.
class CountdownWidget extends StatelessWidget {
  final int seconds;
  final int totalSeconds;
  final String message;

  const CountdownWidget({
    super.key,
    required this.seconds,
    required this.totalSeconds,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    final progress = seconds / totalSeconds;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Mystical icon
        const Icon(
          Icons.remove_red_eye_outlined,
          color: AppColors.accentGold,
          size: 48,
        ),
        const SizedBox(height: 24),

        // Message
        Text(
          message,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 20,
            fontWeight: FontWeight.w500,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 40),

        // Circular countdown
        SizedBox(
          width: 140,
          height: 140,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Background circle
              SizedBox(
                width: 140,
                height: 140,
                child: CircularProgressIndicator(
                  value: 1.0,
                  strokeWidth: 6,
                  color: AppColors.surfaceElevated,
                ),
              ),
              // Progress circle
              SizedBox(
                width: 140,
                height: 140,
                child: CircularProgressIndicator(
                  value: progress,
                  strokeWidth: 6,
                  color: AppColors.primaryGold,
                  strokeCap: StrokeCap.round,
                ),
              ),
              // Seconds text
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '$seconds',
                    style: const TextStyle(
                      color: AppColors.accentGold,
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text(
                    's',
                    style: TextStyle(
                      color: AppColors.textMuted,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // Glowing dots animation indicator
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(3, (i) {
            return AnimatedContainer(
              duration: Duration(milliseconds: 400 + i * 200),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: seconds % 3 == i
                    ? AppColors.accentGold
                    : AppColors.textMuted.withValues(alpha: 0.3),
              ),
            );
          }),
        ),
      ],
    );
  }
}
