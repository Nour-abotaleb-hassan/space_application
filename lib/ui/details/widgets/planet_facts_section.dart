import 'package:flutter/material.dart';

import '../../../core/app_colors.dart';
import '../../../core/app_strings.dart';
import '../../../models/planet.dart';

class PlanetFactsSection extends StatelessWidget {
  const PlanetFactsSection({super.key, required this.planet});

  final Planet planet;

  @override
  Widget build(BuildContext context) {
    final facts = [
      (AppStrings.distanceFromSun, planet.distanceFromSun),
      (AppStrings.lengthOfDay, planet.lengthOfDay),
      (AppStrings.orbitalPeriod, planet.orbitalPeriod),
      (AppStrings.radius, planet.radius),
      (AppStrings.mass, planet.mass),
      (AppStrings.gravity, planet.gravity),
      (AppStrings.surfaceArea, planet.surfaceArea),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _SectionHeading(title: AppStrings.detailAbout),
          const SizedBox(height: 10),
          Text(
            planet.about,
            style: const TextStyle(
              color: AppColors.muted,
              fontSize: 14,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 26),
          const _SectionHeading(title: AppStrings.detailMeasurements),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: AppColors.panel,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.divider),
            ),
            child: Column(
              children: [
                for (var index = 0; index < facts.length; index++)
                  _PlanetFactRow(
                    label: facts[index].$1,
                    value: facts[index].$2,
                    showDivider: index < facts.length - 1,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w700),
    );
  }
}

class _PlanetFactRow extends StatelessWidget {
  const _PlanetFactRow({
    required this.label,
    required this.value,
    required this.showDivider,
  });

  final String label;
  final String value;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 14),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(color: AppColors.muted, fontSize: 13),
                ),
              ),
              const SizedBox(width: 12),
              Flexible(
                child: Text(
                  value,
                  textAlign: TextAlign.end,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
        if (showDivider)
          const Divider(height: 1, thickness: 1, color: AppColors.divider),
      ],
    );
  }
}
