import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../../models/planet.dart';
import 'widgets/planet_detail_header.dart';
import 'widgets/planet_facts_section.dart';
import 'widgets/planet_model_viewer.dart';

class PlanetDetailsScreen extends StatelessWidget {
  const PlanetDetailsScreen({super.key, required this.planet});

  final Planet planet;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.deepSpace,
      body: SafeArea(
        bottom: false,
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: PlanetDetailHeader(
                planet: planet,
                onBack: () => Navigator.of(context).maybePop(),
              ),
            ),
            SliverToBoxAdapter(child: PlanetModelViewer(planet: planet)),
            SliverToBoxAdapter(child: PlanetFactsSection(planet: planet)),
            const SliverToBoxAdapter(child: SizedBox(height: 28)),
          ],
        ),
      ),
    );
  }
}
