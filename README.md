# Space Explorer

A Flutter app for exploring the Sun and the eight planets. The project uses the supplied planet artwork, Space Grotesk fonts, and GLB models.

## Run

1. Open this folder in Android Studio.
2. Let Android Studio finish syncing the Flutter packages.
3. Select an Android emulator or connected device and run `lib/main.dart`.

The Explore screen supports horizontal swiping, arrow navigation, and direct planet selection. Open a planet to read its overview and facts, and drag or pinch the 3D model where the device supports it. A planet image remains available if a 3D model cannot load.

## Project structure

- `lib/core`: shared colors, labels, theme, and asset paths.
- `lib/models`: planet model and solar system data.
- `lib/ui`: splash, explore, and planet details screens with reusable widgets.
- `assets`: supplied images, fonts, and 3D models.
