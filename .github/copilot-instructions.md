# Copilot instructions for love_letters_flutter

## What this app is
- Flutter app using `provider` + `ChangeNotifier` state management.
- Single-page style with bottom nav in `lib/navigation/main_nav.dart` (Home + Surprise).
- Core app state in `lib/providers/app_provider.dart` (xp, streak, messages, currentMessage).
- Data source: JSON file `assets/data/messages.json` loaded with `rootBundle.loadString(...)`.

## Code flow highlights
1. Entry point `lib/main.dart` → `LoveLettersApp` in `lib/app.dart`.
2. App scope sets up `MultiProvider` with `AppProvider` and `appProvider.init()`.
3. UI:
   - `lib/screens/home_screen.dart`: XP/streak display, swipe gesture triggers `addXP` and `incrementStreak` + `randomMessage`.
   - `lib/screens/surprise_screen.dart`: displays `currentMessage` and `Surprise Me` button.
4. Local persistence via `shared_preferences` (`lib/services/storage_service.dart`, also in `app_provider`).
5. Optional components (not currently wired in `app.dart`): `lib/providers/streak_provider.dart`, `lib/providers/xp_provider.dart`, `lib/providers/surprise_provider.dart`.
6. UI helpers: `lib/widgets/swipe_card.dart`, `lib/widgets/heart_particles.dart`.

## Key patterns
- prefer package-style imports: `import '/screens/home_screen.dart';` reflects app structure.
- `notifyListeners()` triggers UI updates after state mutation.
- XP level is computed property: `level => xp ~/ 100`.
- Use `assets` declaration in `pubspec.yaml` (`assets/data/messages.json`) and custom fonts.

## Build/test/debug commands
- Setup: `flutter pub get`
- Static analysis: `flutter analyze`
- Tests: `flutter test` (currently only `test/widget_test.dart` placeholder)
- Run mobile: `flutter run -d <deviceId>` (e.g. `android`, `ios`, `linux`, `macos`, `windows`)
- Run web: `flutter run -d chrome`
- Build apk: `flutter build apk`
- Build iOS: `flutter build ios`
- Clear app data for state reset: uninstall + reinstall or clear shared prefs with `flutter clean` + `flutter pub get`.

## Platform and dependency notes
- `pubspec.yaml` includes extra packages (e.g. `audioplayers`, `flutter_local_notifications`, `google_maps_flutter`, `intl`, `uuid`) that may be unused currently.
- `flutter_lints` is enabled via `analysis_options.yaml` (default Flutter lint set).

## What to avoid/change
- Don’t add another `AppProvider` in `MainNav` in a way that duplicates state keys (`xp`, `streak`) unless consolidating into one provider.
- Keep gesture logic in `HomeScreen` consistent with existing use of `GestureDetector` and `AnimatedContainer`.

## Good first fixes
- Wire `StreakProvider`/`XPProvider`/`SurpriseProvider` into `lib/app.dart` or remove redundant files.
- Add real tests in `test/` and expand coverage around `AppProvider`.
- Clean up unused pub dependencies or add missing feature integration.

## Review and iteration
- When you add/modify state providers, ensure `AppProvider.init()` remains asynchronous and is properly awaited before UI usage.
- Update this file if new navigation, deep link, or platform-specific targets are added.
