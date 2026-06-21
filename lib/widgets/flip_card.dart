import 'dart:math';
import 'package:flutter/material.dart';

/// A card that performs a 3D flip animation between [front] and [back]
/// whenever [showAnswer] changes.
class FlipCard extends StatelessWidget {
  final bool showAnswer;
  final Widget front;
  final Widget back;

  const FlipCard({
    super.key,
    required this.showAnswer,
    required this.front,
    required this.back,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: showAnswer ? 1.0 : 0.0),
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOutCubic,
      builder: (context, value, child) {
        final angle = value * pi;
        final isShowingBack = value > 0.5;

        final content = isShowingBack
            ? Transform(
                alignment: Alignment.center,
                transform: Matrix4.identity()..rotateY(pi),
                child: back,
              )
            : front;

        // A subtle lift partway through the flip makes the motion read as
        // a physical card turning rather than a flat texture swap.
        final lift = sin(value * pi) * 0.06;

        return Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.0012)
            ..scale(1 - lift, 1 - lift, 1.0)
            ..rotateY(angle),
          child: content,
        );
      },
    );
  }
}
