import 'dart:math';
import 'package:flutter/material.dart';
import 'package:tarrot_checker/core/constants/app_colors.dart';

/// Simple shuffle animation: a stack of cards shuffling.
class ShuffleAnimation extends StatefulWidget {
  final VoidCallback? onComplete;

  const ShuffleAnimation({super.key, this.onComplete});

  @override
  State<ShuffleAnimation> createState() => _ShuffleAnimationState();
}

class _ShuffleAnimationState extends State<ShuffleAnimation>
    with TickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    // Repeat shuffling 4 times for a dramatic effect
    _controller.repeat();
    Future.delayed(const Duration(milliseconds: 3200), () {
      if (mounted) {
        _controller.stop();
        widget.onComplete?.call();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return SizedBox(
          width: 200,
          height: 280,
          child: Stack(
            alignment: Alignment.center,
            children: List.generate(6, (index) {
              final offset = sin(_controller.value * pi * 2 + index * 0.8) *
                  (30 + index * 5);
              final rotation =
                  sin(_controller.value * pi * 2 + index * 0.5) * 0.15;

              return Transform.translate(
                offset: Offset(offset, index * -3.0),
                child: Transform.rotate(
                  angle: rotation,
                  child: _buildMiniCard(),
                ),
              );
            }),
          ),
        );
      },
    );
  }

  Widget _buildMiniCard() {
    return Container(
      width: 100,
      height: 160,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.cardBack, AppColors.primaryPurple],
        ),
        border: Border.all(color: AppColors.primaryGold, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryPurple.withValues(alpha: 0.3),
            blurRadius: 8,
            spreadRadius: 1,
          ),
        ],
      ),
      child: const Center(
        child: Icon(
          Icons.auto_awesome,
          color: AppColors.accentGold,
          size: 24,
        ),
      ),
    );
  }
}
