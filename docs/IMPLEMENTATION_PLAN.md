# Implementation Plan

## Phase 1 — Compatibility
- Identify the exact AxManager plugin package structure and lifecycle.
- Build a capability probe for Android 13 / Z2352N.
- Record command exit codes, stdout, stderr, and permission failures.
- Separate detected, supported, unsupported, and untested features.

## Phase 2 — Safe controls
- Add a reversible 60/120 Hz profile only if shell permissions allow it.
- Add per-game Game Mode selection only after checking that game's supported modes.
- Capture original values before every change.
- Provide one-tap restore and restore-on-disable behavior.

## Phase 3 — Validation
- Test each operation independently on the target device.
- Compare repeated baseline and enabled runs under the same game/settings.
- Track frame pacing, sustained performance, temperature state, and battery impact.
- Remove any feature with no measurable benefit or unreliable restoration.

## Non-goals
- Root-only kernel tuning.
- Thermal throttling bypass.
- CPU/GPU overclocking.
- Forced Game Mode values unsupported by a game.
- Aggressive background app killing.
- Unverified sysfs writes.
