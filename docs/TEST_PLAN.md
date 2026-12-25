# Device validation plan

Target: Nubia Neo 2 5G (Z2352N), Android 13, AxManager 3.0.0.r509, shell UID 2000.

1. Install and confirm WebUI loads.
2. Run diagnostics and confirm output identifies the device and shell UID.
3. Enter an installed game package and run Inspect.
4. Confirm available game modes are parsed correctly.
5. For a game listing performance, apply it and confirm current mode changes to performance.
6. Restore and confirm the original mode returns.
7. For Genshin Impact, expect unsupported if the service reports that performance is unavailable; confirm no state or mode change occurs.
8. Reopen WebUI and confirm state file persists.
9. Uninstall only after restoring any saved game mode.

Record command output and AxManager errors. Do not test while the device battery is swollen or damaged.
