import 'package:flutter/material.dart';

import '../../../core/app_assets.dart';
import '../../../core/app_colors.dart';
import '../../../models/planet_catalog.dart';

class PlanetCarousel extends StatelessWidget {
  const PlanetCarousel({
    super.key,
    required this.controller,
    required this.selectedIndex,
    required this.onChanged,
    required this.onPrevious,
    required this.onNext,
  });

  final PageController controller;
  final int selectedIndex;
  final ValueChanged<int> onChanged;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        PageView.builder(
          controller: controller,
          itemCount: PlanetCatalog.all.length,
          onPageChanged: onChanged,
          itemBuilder: (context, index) {
            final planet = PlanetCatalog.all[index];
            final isSelected = index == selectedIndex;
            return AnimatedScale(
              scale: isSelected ? 1 : .82,
              duration: const Duration(milliseconds: 260),
              child: Hero(
                tag: planet.name,
                child: Image.asset(
                  AppAssets.planetImage(planet.assetKey),
                  fit: BoxFit.contain,
                  width: 300,
                  height: 300,
                  filterQuality: FilterQuality.medium,
                ),
              ),
            );
          },
        ),
        Positioned(
          left: 14,
          child: _OrbitArrow(icon: Icons.arrow_back_rounded, onTap: onPrevious),
        ),
        Positioned(
          right: 14,
          child: _OrbitArrow(icon: Icons.arrow_forward_rounded, onTap: onNext),
        ),
        Positioned(
          bottom: 7,
          child: Text(
            '${(selectedIndex + 1).toString().padLeft(2, '0')}  /  ${PlanetCatalog.all.length.toString().padLeft(2, '0')}',
            style: const TextStyle(
              color: AppColors.subtle,
              fontSize: 11,
              letterSpacing: 2,
            ),
          ),
        ),
      ],
    );
  }
}

class _OrbitArrow extends StatelessWidget {
  const _OrbitArrow({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.red,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 42,
          height: 42,
          child: Icon(icon, color: AppColors.white, size: 21),
        ),
      ),
    );
  }
}
