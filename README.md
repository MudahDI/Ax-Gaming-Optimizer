# AX Gaming Optimizer

Device-targeted, non-root gaming optimizer for Nubia Neo 2 5G (Z2352N).

## Target environment
- Device: Nubia Neo 2 5G
- Model: Z2352N
- Android: 13
- Platform: ums9620_2h10
- Execution context: shell UID 2000 (no root)
- AxManager: 3.0.0.r509

## Project rules
- Only expose operations verified on the target device.
- Every setting change must have a reversible restore path.
- Never claim FPS gains without repeatable measurements.
- Do not disable thermal protections or force unsupported Game Mode APIs.
- Do not kill user apps, alter game data, or write undocumented kernel nodes.
- Prefer explicit manual toggles over persistent background services.

## Current verified constraints
- Android Game Mode exists, but Performance mode is not supported by every game.
- Genshin Impact rejected the Performance mode request in the supplied device test.
- Display modes observed: 1080x2400 at 60 Hz and 120 Hz.
- CPU governors reported as schedutil.
- Thermal HAL 2.0 was connected; thermal status was 0 during diagnostics.

## Development status
Initial repository scaffold. No optimization is considered implemented until its command, permission, effect, and restore behavior are verified on Z2352N.

## Planned modules
1. Device diagnostics and capability detection.
2. Reversible display refresh-rate profile.
3. Per-game Android Game Mode integration with support detection.
4. Safe system/UI tuning only where measurable and reversible.
5. Benchmark log and before/after comparison.

## Safety
AX Gaming Optimizer will not bypass Android thermal safeguards, request root-only access, or advertise unsupported hardware controls.
