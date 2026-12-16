# Standby Pro

**An open-source bedside clock for a phone, tablet or browser tab you leave on the nightstand.** Four clock faces, four dark themes, optional weather and a quiet focus timer. No account, ads or analytics.

**[Try it in your browser](https://ghostzy0.github.io/standby-pro/demo/)** · [Setup guide](https://ghostzy0.github.io/standby-pro/guide.html) · [Releases](https://github.com/Ghostzy0/standby-pro/releases) · [Privacy](https://ghostzy0.github.io/standby-pro/privacy.html) · [Contribute](#contribute)

![Standby Pro showing a large digital clock beside live weather for Paris](docs/assets/browser-weather.png)

> **Status: preview.** The browser version works today. Android and iOS build from source, but there is no signed app to install yet, and it has not been tested on physical phones ([#4](https://github.com/Ghostzy0/standby-pro/issues/4)).

## Features

- **Clocks:** Digital, Analog, Flip and Text faces, in 12 or 24-hour time, with optional seconds.
- **Themes:** Aurora, Night Red, Solar and Matrix, plus glow, brightness and a warm night tint from 20:00 to 07:00.
- **Layouts:** one large clock, or two widgets side by side. Quiet display hides the controls.
- **Focus timer:** 5, 15, 25 or 45 minutes with pause and reset. It is visual only: no sound, no notification, and it resets when the app closes.
- **Weather:** off by default. Pick from 18 cities, in Celsius or Fahrenheit; it never asks for your location.
- **Screen care:** optional small pixel shifts each minute, disabled when your system asks for reduced motion.
- **Local settings:** preferences stay on your device.

![The Layouts screen with ready-made clock arrangements](docs/assets/layouts.png)

## Run it from source

You need Flutter **3.41.9** (Dart 3.11.5).

```sh
git clone https://github.com/Ghostzy0/standby-pro.git
cd standby-pro/app
flutter pub get --enforce-lockfile
flutter run -d chrome
```

Android also needs JDK 17 and the Android SDK. iOS needs macOS, Xcode and CocoaPods. The [setup guide](https://ghostzy0.github.io/standby-pro/guide.html) covers installing, updating and removing it.

## Contribute

New contributors are welcome. Start with a [good first issue](https://github.com/Ghostzy0/standby-pro/issues?q=is%3Aissue+is%3Aopen+label%3A%22good+first+issue%22), or test on a real phone and report what you see in [#4](https://github.com/Ghostzy0/standby-pro/issues/4). [CONTRIBUTING.md](CONTRIBUTING.md) has the setup and the checks to run.

## Know the limits

Calendar events are clearly labelled **samples**. Audio metadata is **unavailable** and playback is not started. No calendar, GPS, photo or notification permission is requested by this improved version. Android has INTERNET permission for optional weather.

Android can request screen-on and window brightness while the app is visible; the legacy persisted `keepAwakeWhileCharging` field now has an accurate foreground-only UI label. There is no charger detection or lock-screen/background service. iOS and web have app-local dimming; native keep-awake/brightness controls are unavailable. This app does not replace Apple's system StandBy or include a WidgetKit extension. Pixel shifting does not guarantee burn-in prevention or battery life.

This is a **source and browser-preview release**. No production signed APK/IPA is supplied. Physical Android/iPhone, TalkBack/VoiceOver, signing/update identity, charging/lock-screen, battery/thermal/OLED acceptance remain [tracked gaps](https://github.com/Ghostzy0/standby-pro/issues/4).

## Reproduce the recorded release

Recorded toolchain: Flutter **3.41.9**, Dart **3.11.5**. [Dated build evidence](docs/evidence/native-hosted-builds-2026-10-24.md) records the tested hosts and native configurations. Version 1.2.0-preview.1 passes 50 tests, analysis and web compilation on a local Windows host; native builds were last recorded for 1.1.0-preview.2.

```sh
git clone https://github.com/Ghostzy0/standby-pro.git
cd standby-pro
git checkout v1.2.0-preview.1 # recorded release
cd app
flutter pub get --enforce-lockfile
flutter analyze
flutter test
flutter build web --release --base-href /standby-pro/demo/ --no-web-resources-cdn
```

For local serving, keep that base path or rebuild with `--base-href /`. Android additionally needs JDK 17 and a compatible Android SDK/Gradle; configure release signing outside Git. The improved release configuration no longer falls back to debug signing. iOS needs macOS/Xcode/CocoaPods and signing for a physical phone. See [setup, installation, update and uninstall](https://ghostzy0.github.io/standby-pro/guide.html) and versioned [release notes](docs/releases/).

The [Flutter checks](https://github.com/Ghostzy0/standby-pro/actions/workflows/flutter.yml) workflow runs locked dependency resolution, analysis, tests and web compilation when app code changes. Maintainers can use **Run workflow** with `android-debug` or `ios-simulator` to check native compilation on a standard GitHub-hosted runner. These jobs publish no binary and establish no physical-device, accessibility or production-signing acceptance. The versioned preview above remains the recorded release.

Preferences retain their v1 key; invalid fields use safe defaults. Weather remains disabled when migrating old settings. Removing the app/site storage clears local preferences. A signing-identity change can require reinstalling and losing settings. Baseline and improved builds retain the same package ID and are alternative builds of one lineage.

AI setup prompt: “Clone Ghostzy0/standby-pro at v1.2.0-preview.1. Read CONTEXT.md and release notes, use Flutter 3.41.9, run locked dependencies, analysis and tests. Report native signing/device gaps before building.”

## Preserved baseline and provenance

The existing repository, original history and community remain intact. [v1.0.0-baseline.1](https://github.com/Ghostzy0/standby-pro/releases/tag/v1.0.0-baseline.1) tags exact historical source 9ce5e167. All 10 existing tests and analysis passed on the current host before app changes.

A separate [standby-pro-baseline](https://github.com/Ghostzy0/standby-pro-baseline) repository preserves all 83 original app files with SHA256 provenance. Its baseline.2 packaging patch restores original ignored Gradle wrapper files; no app redesign is mixed into that baseline. Historical third-party listing captures remain in old Git but are excluded from the current distribution. [Fidelity boundaries](docs/releases/provenance-and-fidelity.md) explain why no faithful third-party replica is claimed.

## Project and evidence

- `app/lib/src/`: settings/domain, controller/services, clock policies, display and focus timer.
- `app/test/`: migration, persistence failure, async races/disposal, weather validation, navigation/compact/landscape/large-text regressions.
- `app/tool/capture_test.dart`: explicit synthetic screenshot harness with real SDK Roboto fonts; run with STANDBY_FLUTTER_ROOT set and `flutter test tool/capture_test.dart --update-goldens`.
- [PLAN.md](PLAN.md), [CONTEXT.md](CONTEXT.md), [CHANGELOG.md](CHANGELOG.md), [FUTURE-IDEAS.md](FUTURE-IDEAS.md).
- [Independent assisted audits](docs/audits/), [runtime/build evidence](docs/evidence/), [platform research](docs/research/platform-and-product.md).

## Privacy, dependencies and licence

No account, ads, payments or analytics. Preferences stay on device. Optional weather exposes IP and selected public-city coordinates to Open-Meteo. Weather data: **Open-Meteo, CC BY 4.0**; its free endpoint is **noncommercial** under [provider terms](https://open-meteo.com/en/terms). Monetised distribution needs suitable service rights; no paid fallback is configured.

Original source is [MIT](LICENSE). Resolved dependency licences are in [THIRD-PARTY-NOTICES.txt](THIRD-PARTY-NOTICES.txt) and the app licence screen; [inventory](docs/dependencies.md). No competitor artwork is bundled. Read [contributing](CONTRIBUTING.md) and [security reporting](SECURITY.md).
