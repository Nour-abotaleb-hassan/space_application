import 'package:flutter/material.dart';

import '../../core/app_assets.dart';
import '../../core/app_colors.dart';
import '../../core/app_strings.dart';
import '../explore/explore_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  void _openExplore(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const ExploreScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.deepSpace,
      body: SafeArea(
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(AppAssets.universeHero, fit: BoxFit.cover),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0x1A0E0E0E),
                    Color(0x160E0E0E),
                    AppColors.deepSpace,
                  ],
                  stops: [0, .55, 1],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(28, 34, 28, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    AppStrings.universeTitle,
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 48,
                      height: .98,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -1.6,
                    ),
                  ),
                  const Spacer(),
                  Center(
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () => _openExplore(context),
                        icon: const Icon(Icons.arrow_forward_rounded, size: 22),
                        label: const Text(AppStrings.beginExploring),
                        iconAlignment: IconAlignment.end,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
