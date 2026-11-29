# JuaVolt

Flutter/Dart offline-first solar micro-grid operations OS. See build instructions below.

## Build

`flutter pub get && flutter analyze && flutter test`

Web: `flutter build web --wasm` (deploy `build/web` to Vercel).
Android: `flutter build apk --release` (`build/app/outputs/flutter-apk/app-release.apk`).

Energy figures are planning estimates, not protective controls. Verify battery chemistry and inverter manufacturer limits. Local records remain on this device and do not sync automatically.
