# AX Gaming Optimizer

Target project: Nubia Neo 2 5G (Z2352N), Android 13, platform ums9620_2h10, AxManager 3.0.0.r509, shell UID 2000 without root.

## Current implementation: 0.2.0

- Read-only device diagnostics.
- Inspect Android GameManager's current and available modes for a package.
- Apply Performance mode only if the game reports it as supported.
- Save the previous mode, verify the change, and provide a restore action.
- No boot scripts, persistent loops, or automatic changes at installation.

## Why the old reference tweaks are not copied

The supplied CMDLite archive includes root-only kernel writes, thermal overrides, battery-control writes, app/process killing, game-data modification, and broad network/system changes. Those operations are not appropriate for a shell UID 2000 plugin and several can destabilize or damage the device. They are excluded.

CPU/GPU clock tuning, governor changes, thermal policy control, and guaranteed FPS gains are not claimed. GameManager support differs by game. If a package does not list Performance mode, AX will not force it.

## Validation status

- Shell syntax: checked locally.
- GameManager logic: tested with mocked command responses, including supported, unsupported, restore, and invalid-package paths.
- AxManager WebUI and real-device behavior on Z2352N: not yet verified.
- No FPS improvement claim is made.

See [feature matrix](docs/FEATURE_MATRIX.md) and [device test plan](docs/TEST_PLAN.md).
