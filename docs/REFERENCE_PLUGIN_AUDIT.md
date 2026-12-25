# Reference Plugin Audit

Audited archives supplied for AX Gaming Optimizer development:
- CMDLite 2612
- Stellar v22.0 release5.3

## Confirmed AxManager packaging markers

CMDLite module metadata:
- `axeronPlugin=13000`
- `id=cmd_tweaks`

Stellar module metadata:
- `axeronPlugin=14700`
- `id=stellar`

Both use a Magisk-style ZIP layout with `module.prop`, `action.sh`, `customize.sh`, `service.sh`, and `uninstall.sh`. This establishes a useful packaging reference, but does not by itself prove which AxManager plugin API versions are accepted by the user's installed AxManager build.

## CMDLite findings

- Uses `/storage/emulated/0/Android/media/.sosp/` for runtime state.
- Uses `action.sh` to install/launch its WebUI APK.
- Runs long-lived shell scripts from `service.sh`.
- Includes per-app monitoring, profile scripts, thermal controls, charging controls, and system-setting changes.

### Do not port these behaviors blindly

The supplied scripts contain high-risk or device-dependent operations, including:
- Repeatedly killing application processes.
- Writing to battery/charging sysfs nodes.
- Attempting to disable thermal controls.
- Raising thread scheduling priority and changing CPU affinity/uclamp.
- Writing undocumented vendor settings and device_config values.
- Performing package compilation and filesystem maintenance automatically.

These operations are not accepted as AX features. Each candidate command must be independently permission-tested, reversible, and shown to be safe on Z2352N.

## Stellar findings

- Declares `axeronPlugin=14700`.
- Detects Axeron through the `AXERON=true` environment variable.
- Uses `/data/user_de/0/com.android.shell/axeron/plugins/<id>/` for plugin config.
- Places its daemon under `/data/user_de/0/com.android.shell/axeron/bin/`.
- Uses a delayed `service.sh` to start a native daemon.

### Do not port blindly

The supplied installer deletes its prior config directory and attempts to uninstall `bellavita.toast`. Its daemon is an opaque native binary and its behavior cannot be validated from shell source alone. AX will not inherit either behavior.

## AX implementation decision

Use these archives only to establish packaging conventions and possible Axeron paths. Build AX Gaming Optimizer independently:
1. Minimal plugin metadata and lifecycle.
2. Device/capability diagnostics first.
3. Explicit manual controls only.
4. Capture original values before changes.
5. Restore original values on disable/uninstall.
6. No opaque daemon, root requirement, thermal bypass, aggressive app killing, or undocumented sysfs writes.

## Target

Nubia Neo 2 5G, Z2352N, Android 13, ums9620_2h10, shell UID 2000 (non-root), AxManager 3.0.0.r509.
