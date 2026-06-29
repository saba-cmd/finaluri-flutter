import 'package:flutter/material.dart';

class AnimatedTemperature extends StatelessWidget {
  final double temperature;

  const AnimatedTemperature({super.key, required this.temperature});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: temperature),
      duration: const Duration(seconds: 2),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Text(
          '${value.round()}°',
          style: Theme.of(context).textTheme.displayLarge?.copyWith(
                fontWeight: FontWeight.w800,
                fontSize: 80,
                color: Colors.white,
              ),
        );
      },
    );
  }
}
