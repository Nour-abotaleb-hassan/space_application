class AppAssets {
  AppAssets._();

  static const String universeHero = 'assets/images/space/universe_hero.png';
  static const String moonCard = 'assets/images/space/moon_card.png';
  static const String lunarSurface = 'assets/images/space/lunar_surface.png';

  static String planetImage(String fileName) =>
      'assets/images/planets/$fileName.png';
  static String planetModel(String fileName) =>
      'assets/models/solar_system_3d/$fileName.glb';
}
