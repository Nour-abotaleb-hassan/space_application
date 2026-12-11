import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../../core/app_strings.dart';
import '../../models/planet.dart';
import '../../models/planet_catalog.dart';
import '../details/planet_details_screen.dart';
import 'widgets/discover_banner.dart';
import 'widgets/planet_carousel.dart';
import 'widgets/planet_picker.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  late final PageController _pageController;
  int _selectedIndex = 3;

  Planet get _selectedPlanet => PlanetCatalog.all[_selectedIndex];

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _selectedIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _changePlanet(int delta) {
    final next = (_selectedIndex + delta)
        .clamp(0, PlanetCatalog.all.length - 1)
        .toInt();
    _pageController.animateToPage(
      next,
      duration: const Duration(milliseconds: 360),
      curve: Curves.easeOutCubic,
    );
  }

  void _selectPlanet(int index) {
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 360),
      curve: Curves.easeOutCubic,
    );
  }

  void _openDetails(Planet planet) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => PlanetDetailsScreen(planet: planet),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.deepSpace,
      body: SafeArea(
        child: Column(
          children: [
            const _ExploreHeader(),
            const DiscoverBanner(),
            Expanded(
              child: PlanetCarousel(
                controller: _pageController,
                selectedIndex: _selectedIndex,
                onChanged: (index) => setState(() => _selectedIndex = index),
                onPrevious: () => _changePlanet(-1),
                onNext: () => _changePlanet(1),
              ),
            ),
            Text(
              _selectedPlanet.name,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 10, 24, 6),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => _openDetails(_selectedPlanet),
                  icon: const Icon(Icons.arrow_forward_rounded, size: 21),
                  label: Text(
                    '${AppStrings.explorePlanet} ${_selectedPlanet.name}',
                  ),
                  iconAlignment: IconAlignment.end,
                ),
              ),
            ),
            PlanetPicker(
              selectedIndex: _selectedIndex,
              onSelect: _selectPlanet,
            ),
            const SizedBox(height: 5),
          ],
        ),
      ),
    );
  }
}

class _ExploreHeader extends StatelessWidget {
  const _ExploreHeader();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: 48,
      child: Center(
        child: Text(
          AppStrings.explore,
          style: TextStyle(fontSize: 19, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
