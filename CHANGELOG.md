# Changelog

## [VL-02] Split domain repositories — 2026-12-21

**Files**
- `lib/domain/repositories/heart_rate_device_repository.dart` — created: moved HeartRateDeviceRepository from repositories.dart
- `lib/domain/repositories/pairing_tag_reader.dart` — created: moved PairingTagReader from repositories.dart
- `lib/domain/repositories/device_catalog_repository.dart` — created: moved DeviceCatalogRepository from repositories.dart
- `lib/domain/repositories/session_repository.dart` — created: moved SessionRepository from repositories.dart
- `lib/domain/repositories/repositories.dart` — deleted: types now live in one file each

**Notes**
- Behavior unchanged; file-per-repository only.

**Commit**
`refactor(domain): split repository interfaces into separate files (VL-02)`

## [VL-02] Split device entities — 2026-12-21

**Files**
- `lib/domain/entities/discovered_device.dart` — created: moved DiscoveredDevice from device.dart
- `lib/domain/entities/link_state.dart` — created: moved LinkState from device.dart
- `lib/domain/entities/device_profile.dart` — created: moved DeviceProfile from device.dart
- `lib/domain/entities/session_summary.dart` — created: moved SessionSummary from device.dart
- `lib/domain/entities/device.dart` — deleted: types now live in one file each

**Notes**
- Behavior unchanged; file-per-entity only.

**Commit**
`refactor(domain): split device types into separate entity files (VL-02)`

## [VL-02] Device domain types — 2026-12-21

**Files**
- `lib/domain/entities/device.dart` — created: DiscoveredDevice, LinkState, DeviceProfile, SessionSummary

**Notes**
- DeviceProfile.fallback uses alertLowBpm 45 / alertHighBpm 120 with empty model and manufacturer.
- SessionSummary.toJson writes startedAt and endedAt as UTC ISO-8601 strings.

**Commit**
`feat(domain): add device discovery, link, profile, and session types (VL-02)`

## [VL-02] HeartRateSample entity — 2026-12-21

**Files**
- `lib/domain/entities/heart_rate_sample.dart` — created: Equatable sample with bpm, at, rrIntervalsMs, sensorContact, energyExpendedKj

**Notes**
- `at` is phone receive time for the 60-second window; `sensorContact` is null when the sensor does not report skin contact; `energyExpendedKj` is optional per the Bluetooth Heart Rate spec.

**Commit**
`feat(domain): add HeartRateSample entity (VL-02)`

## [VL-01] Material UI import for CI — 2025-12-21

**Files**
- `lib/main.dart` — changed: import `package:material_ui/material_ui.dart` instead of deprecated `flutter/material.dart`
- `pubspec.yaml` — changed: add `material_ui` dependency (Flutter 3.50+ stable CI)

**Notes**
- GitHub Actions `flutter-action` stable channel reports `deprecated_member_use` on the in-SDK Material library; standalone package clears analyze.

**Commit**
`fix(kickoff): migrate to material_ui for Flutter 3.50 analyze (VL-01)`

## [VL-01] Kickoff — 2025-12-21

**Files**
- `lib/main.dart` — changed: minimal VitalLinkApp shell with Material 3 blue theme
- `test/widget_test.dart` — changed: smoke test for VitalLink text (replaces counter test)
- `lib/core/.gitkeep` — created: preserve core folder in Git
- `lib/domain/entities/.gitkeep` — created: preserve domain entities folder
- `lib/domain/repositories/.gitkeep` — created: preserve domain repositories folder
- `lib/data/ble/.gitkeep` — created: preserve BLE data layer folder
- `lib/data/nfc/.gitkeep` — created: preserve NFC data layer folder
- `lib/data/firebase/.gitkeep` — created: preserve Firebase data layer folder
- `lib/data/graphql/.gitkeep` — created: preserve GraphQL data layer folder
- `lib/presentation/bloc/.gitkeep` — created: preserve presentation bloc folder
- `lib/presentation/pages/.gitkeep` — created: preserve presentation pages folder
- `lib/presentation/widgets/.gitkeep` — created: preserve presentation widgets folder
- `analysis_options.yaml` — changed: additional linter rules for subscriptions, sinks, locals, print, const
- `.github/workflows/ci.yml` — created: CI workflow with analyze and test on stable Flutter

**Notes**
- Scaffold-only home; layered lib folders ready for BLE heart-rate work in later tickets.

**Commit**
`feat(kickoff): VL-01 project scaffold and CI (VL-01)`