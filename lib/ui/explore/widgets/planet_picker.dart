import 'package:flutter/material.dart';

import '../../../core/app_assets.dart';
import '../../../core/app_colors.dart';
import '../../../models/planet_catalog.dart';

class PlanetPicker extends StatelessWidget {
  const PlanetPicker({
    super.key,
    required this.selectedIndex,
    required this.onSelect,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 67,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: PlanetCatalog.all.length,
        separatorBuilder: (_, _) => const SizedBox(width: 9),
        itemBuilder: (context, index) => _PlanetThumb(
          planetName: PlanetCatalog.all[index].name,
          assetKey: PlanetCatalog.all[index].assetKey,
          selected: index == selectedIndex,
          onTap: () => onSelect(index),
        ),
      ),
    );
  }
}

class _PlanetThumb extends StatelessWidget {
  const _PlanetThumb({
    required this.planetName,
    required this.assetKey,
    required this.selected,
    required this.onTap,
  });

  final String planetName;
  final String assetKey;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: planetName,
      selected: selected,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(26),
        child: Container(
          width: 55,
          height: 55,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: selected ? AppColors.panelSoft : Colors.transparent,
            border: Border.all(
              color: selected ? AppColors.red : AppColors.divider,
              width: selected ? 1.5 : 1,
            ),
            shape: BoxShape.circle,
          ),
          child: Image.asset(
            AppAssets.planetImage(assetKey),
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
