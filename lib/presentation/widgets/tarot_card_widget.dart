import 'dart:math';
import 'package:flutter/material.dart';
import 'package:tarrot_checker/core/constants/app_colors.dart';
import 'package:tarrot_checker/core/constants/tarot_cards_data.dart';
import 'package:tarrot_checker/data/models/tarot_card_model.dart';

/// A Tarot card widget with flip animation.
/// Shows the card back when [showFront] is false, and the card face when true.
class TarotCardWidget extends StatefulWidget {
  final TarotCardModel? card;
  final bool showFront;
  final VoidCallback? onTap;
  final double width;
  final double height;

  const TarotCardWidget({
    super.key,
    this.card,
    this.showFront = false,
    this.onTap,
    this.width = 120,
    this.height = 200,
  });

  @override
  State<TarotCardWidget> createState() => _TarotCardWidgetState();
}

class _TarotCardWidgetState extends State<TarotCardWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _flipAnimation;
  bool _showFrontSide = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _flipAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
    _showFrontSide = widget.showFront;
    if (_showFrontSide) {
      _controller.value = 1.0;
    }
  }

  @override
  void didUpdateWidget(TarotCardWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.showFront && !oldWidget.showFront) {
      _flip();
    }
  }

  void _flip() {
    if (!_showFrontSide) {
      _controller.forward();
      setState(() => _showFrontSide = true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: AnimatedBuilder(
        animation: _flipAnimation,
        builder: (context, child) {
          final angle = _flipAnimation.value * pi;
          final isBack = _flipAnimation.value < 0.5;

          return Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001)
              ..rotateY(angle),
            child: isBack ? _buildCardBack() : _buildCardFront(),
          );
        },
      ),
    );
  }

  Widget _buildCardBack() {
    return Container(
      width: widget.width,
      height: widget.height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.cardBack,
            AppColors.primaryPurple,
            AppColors.cardBack,
          ],
        ),
        border: Border.all(color: AppColors.primaryGold, width: 2),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryPurple.withValues(alpha: 0.4),
            blurRadius: 12,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.auto_awesome,
              color: AppColors.accentGold,
              size: widget.width * 0.3,
            ),
            const SizedBox(height: 8),
            Text(
              '✦ TAROT ✦',
              style: TextStyle(
                color: AppColors.accentGold,
                fontSize: widget.width * 0.1,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardFront() {
    final card = widget.card;
    if (card == null) return _buildCardBack();

    return Transform(
      alignment: Alignment.center,
      transform: Matrix4.identity()..rotateY(pi),
      child: Transform.rotate(
        angle: card.isReversed ? pi : 0,
        child: Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: AppColors.surfaceCard,
            border: Border.all(
              color: card.isReversed
                  ? AppColors.error.withValues(alpha: 0.7)
                  : AppColors.primaryGold,
              width: 2,
            ),
            boxShadow: [
              BoxShadow(
                color: (card.isReversed ? AppColors.error : AppColors.primaryGold)
                    .withValues(alpha: 0.3),
                blurRadius: 12,
                spreadRadius: 2,
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Stack(
              children: [
                // Try to load asset image, fallback to text
                Positioned.fill(
                  child: Image.asset(
                    card.assetPath,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => _buildPlaceholderFront(card),
                  ),
                ),
                // Card name overlay at bottom
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.85),
                        ],
                      ),
                    ),
                    child: Text(
                      card.name,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: widget.width * 0.085,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
                // Reversed indicator
                if (card.isReversed)
                  Positioned(
                    top: 4,
                    right: 4,
                    child: Transform.rotate(
                      angle: card.isReversed ? pi : 0,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppColors.error.withValues(alpha: 0.8),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          'R',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: widget.width * 0.08,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Placeholder when card image asset is not yet available.
  Widget _buildPlaceholderFront(TarotCardModel card) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.surfaceElevated,
            AppColors.surfaceDark,
          ],
        ),
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                _getCardIcon(card),
                color: AppColors.accentGold,
                size: widget.width * 0.25,
              ),
              const SizedBox(height: 8),
              Text(
                card.name,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.textGold,
                  fontSize: widget.width * 0.09,
                  fontWeight: FontWeight.bold,
                ),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Text(
                card.id,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.textMuted,
                  fontSize: widget.width * 0.065,
                  fontStyle: FontStyle.italic,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _getCardIcon(TarotCardModel card) {
    if (card.arcanaType == ArcanaType.major) {
      return Icons.star;
    }
    switch (card.suit) {
      case Suit.wands:
        return Icons.local_fire_department;
      case Suit.cups:
        return Icons.local_bar;
      case Suit.swords:
        return Icons.bolt;
      case Suit.pentacles:
        return Icons.monetization_on;
      default:
        return Icons.auto_awesome;
    }
  }
}
