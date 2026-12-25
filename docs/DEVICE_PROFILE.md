# Z2352N Device Profile

Profile source: user-provided diagnostics in the project conversation.

| Property | Observed value |
|---|---|
| Model | Z2352N |
| Android | 13 |
| Platform | ums9620_2h10 |
| Shell identity | UID 2000, non-root |
| AxManager | 3.0.0.r509 |
| Display | 1080x2400 |
| Refresh rates | 60 Hz and 120 Hz |
| CPU governor | schedutil |
| Thermal HAL | 2.0 connected |
| Thermal status during capture | 0 |

## Known API limitation
Android Game Mode is present. A Performance-mode request for `com.miHoYo.GenshinImpact` returned:

```
Game mode: performance not supported by com.miHoYo.GenshinImpact
```

Therefore, the app must query support and report unsupported modes rather than claiming success.

## Unknowns requiring device verification
- Exact AxManager plugin manifest and lifecycle contract.
- Writable display settings and persistence behavior under shell UID 2000.
- Supported per-game Game Mode modes across installed games.
- Available performance/thermal APIs exposed to the shell user.
- Any vendor-specific controls and their permission requirements.

Unknown controls must remain disabled until verified.
