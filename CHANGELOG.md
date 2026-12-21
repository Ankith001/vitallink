# Changelog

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