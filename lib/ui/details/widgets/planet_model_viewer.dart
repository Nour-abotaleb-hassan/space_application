import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';

import '../../../core/app_assets.dart';
import '../../../core/app_colors.dart';
import '../../../core/app_strings.dart';
import '../../../models/planet.dart';

class PlanetModelViewer extends StatefulWidget {
  const PlanetModelViewer({super.key, required this.planet});

  final Planet planet;

  @override
  State<PlanetModelViewer> createState() => _PlanetModelViewerState();
}

class _PlanetModelViewerState extends State<PlanetModelViewer> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 22),
      child: Container(
        height: 320,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: AppColors.panel,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: AppColors.divider),
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            _PlanetImage(planet: widget.planet),
            ModelViewer(
              src: AppAssets.planetModel(widget.planet.assetKey),
              alt: widget.planet.name,
              backgroundColor: Colors.transparent,
              cameraControls: true,
              autoRotate: true,
            ),
            const Positioned(
              left: 14,
              top: 14,
              child: _ModelBadge(label: AppStrings.interactiveModel),
            ),
            const Positioned(
              right: 14,
              bottom: 12,
              child: Text(
                AppStrings.modelDisclaimer,
                style: TextStyle(color: AppColors.muted, fontSize: 11),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PlanetImage extends StatelessWidget {
  const _PlanetImage({required this.planet});

  final Planet planet;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Image.asset(
        AppAssets.planetImage(planet.assetKey),
        fit: BoxFit.contain,
        width: 250,
        height: 250,
      ),
    );
  }
}

class _ModelBadge extends StatelessWidget {
  const _ModelBadge({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.deepSpace.withValues(alpha: .82),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: AppColors.divider),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
        child: Text(
          label,
          style: const TextStyle(
            color: AppColors.white,
            fontSize: 9,
            letterSpacing: 1,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
