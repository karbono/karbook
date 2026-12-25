import 'package:flutter/material.dart';
import 'expressive.dart';

class AuthLoadingScreen extends StatelessWidget {
  static const screenKey = Key('authLoadingScreen');

  const AuthLoadingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return Scaffold(
      key: screenKey,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset('assets/icon/absorb_k.png', width: 72, height: 72),
            ),
            const SizedBox(height: 20),
            Text(
              'K A R B O O K',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: primary,
                letterSpacing: 6,
                fontWeight: FontWeight.w300,
              ),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: 24,
              height: 24,
              child: AdaptiveSpinner(
                strokeWidth: 2,
                color: primary.withValues(alpha: 0.5),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
