# JuaVolt

**Flutter/Dart solar micro-grid operations workspace** for load planning, battery health records and PAYG credit tracking.

## Features
- Solar yield, usable battery energy, depth-of-discharge and autonomy calculations in a pure-Dart engine.
- Appliance load simulator with critical, essential and sheddable tiers; inverter continuous/surge warning.
- Battery voltage, SoC, cycle and inspection-note ledger with Safe / Caution DoD / Deep Discharge labels.
- PAYG tenant/kiosk meters, balances, daily burn estimates, search, status filtering and top-ups.
- Admin / operator role switcher, three themes, local offline persistence and Android release download link.
- Responsive Flutter Material 3 interface with mobile bottom navigation.

## Run and build
Install Flutter stable (Dart 3.4+), then:
```bash
flutter create --platforms=web,android --project-name juavolt .
flutter pub get
flutter analyze
flutter test
flutter run
flutter build web --wasm
flutter build apk --release
```

The CI workflow generates the Flutter platform scaffolding, runs analysis/tests, builds Wasm web and Android APK artifacts. The APK output is `build/app/outputs/flutter-apk/app-release.apk`; web output is `build/web`.

## Vercel
Configure the project to use the Flutter SDK in its build environment, set build command to `flutter create --platforms=web --project-name juavolt . && flutter pub get && flutter build web --wasm`, and output directory to `build/web`. The included `vercel.json` provides SPA fallback routing.

## APK download
The in-app link targets the latest GitHub release asset:
`https://github.com/kennedy-blip/jua-volt/releases/latest/download/JuaVolt.apk`.
Tag a release as `v1.0.0` (or later) after CI succeeds. The release workflow attaches the generated APK; rename the asset to `JuaVolt.apk` in the release if required by the download URL.

## Important engineering limits
All outputs are planning estimates. Runtime currently uses battery nominal kWh × SoC × allowed DoD × inverter efficiency divided by enabled load watts; solar daily yield uses array watts × equivalent sun-hours × weather factor × 0.82. It does not model battery voltage curves, temperature derating, charge-controller clipping, cable losses, inverter idle draw, motor start duration, battery chemistry-specific voltage thresholds or time-varying irradiance. Do not use it as a protective relay or substitute for a certified BMS/inverter configuration.

Records use device-local SharedPreferences. They do not synchronize between devices and may be removed by browser storage cleanup. Export/backup and authenticated multi-user synchronization are not yet implemented. Role switching is an operator workflow aid, not an authentication or security boundary. Validate site limits against equipment manuals and a qualified solar engineer before operational use.
