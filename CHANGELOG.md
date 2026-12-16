# Change and patch log

## v1.2.0-preview.1 — weather, 16 December 2026

- Fixes overcast skies being shown as "Partly cloudy" and drizzle being shown as "Rain" (#16).
- Adds a Celsius or Fahrenheit choice. Saved settings stay on Celsius (#17).
- Offers 18 cities instead of 4, still without location permission (#18).
- Rewrites the README opening and adds a first pull request guide.

Verification: 50 tests, analysis and the web release build pass locally on Windows with Flutter 3.41.9. No native build was made for this version, and device acceptance remains open in #4.

## v1.1.0-preview.3 — timer pause feedback, 25 October 2026

- A paused session now says Paused and offers Resume focus. Reset, choosing a fresh duration and completion keep distinct ready/complete states. The existing injected-clock regression covers pause hold, resume, reset and completion; total test count stays44. App build advances to1.1.0+4. Source CI passes44 tests, analysis and web compilation; a clean compiled-browser run verifies the corrected pause/resume/reset feedback. Native simulator validation of the fixed package remains pending and is recorded separately.

## v1.1.0-preview.2 — licence packaging and build verification,24 October2026

- Bundles the app's full MIT notice and exposes it alongside Roboto in the existing open-source licences screen; package build advances to1.1.0+3.
- Adds regression coverage for keyboard Quiet display recovery, clock semantics, reduced motion, large-text landscape settings, method-channel errors and bundled licence registration.
- Adds pinned Flutter CI with manual Android debug/iOS simulator compilation. Official checkout v6 uses Node24 without the previous runner deprecation warning.
- Records independently reviewed native build evidence and its limits. No native production binary, phone/accessibility/signing/update or power/display acceptance is claimed. Original clock/timer/weather behavior and the historical baseline remain unchanged.

## v1.0.0-baseline.1 — archival source, 23 October 2026

Exact historical source `9ce5e1676a1eae2681037d75eb354cd76addf207`, root VERSION 1.00 / app 1.0.0+1. No source patch or redesign. No production binary promised. Current verification and known shortcomings are documented separately; original May verification is historical only.

## Improvement planning checkpoint

The planned improvement is published below as1.1.0-preview.1. See PLAN.md and CONTEXT.md for the accepted source/web scope and remaining native gates.

## v1.1.0-preview.1 — source and browser preview,23 October2026

- Adds Display, Layouts, Timer and Settings navigation and About/data-status information; preserves all four original clock faces/themes.
- Adds a local visual focus timer with presets, pause/reset and explicit foreground/no-alarm limits.
- Makes weather opt-in with four public cities, real extrema, provider timezone conversion, visible timestamps/loading/failure and attribution. Removes sample-as-live expectations.
- Hardens old/corrupt preferences, ordered persistence/failure feedback, async disposal/races and lifecycle cadence. Minute-level pixel shifts respect reduced motion.
- Labels sample calendar and unavailable audio; removes unused sensitive permissions and misleading charger/battery signals. Removes implicit Android debug signing for release builds.
- Bundles licensed Roboto typography after network testing found an implicit remote font request. Adds dependency notices, security/contribution guidance, static docs/landing pages and honest setup/privacy/FAQ content.
- Fixes large-text display overflow and documentation image distortion found by runtime review.

Verification:34 tests, analysis and web release build pass from a fresh remote clone; browser workflow/mobile preview and three assisted reviews. Physical devices, native signing, assistive technology and long-run battery/OLED acceptance remain open. This preview is not a production signed native release.
