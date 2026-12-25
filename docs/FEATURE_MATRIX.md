# Feature matrix

| Reference feature | Shell-mode status | AX implementation |
|---|---|---|
| CPU/GPU frequency and governor tuning | Root/kernel-node access required; unavailable in tested UID 2000 context | Excluded |
| Thermal policy override | Unsafe and requires privileged vendor access | Excluded |
| Process/thread priority and affinity | Not safely available to the tested shell context | Excluded |
| App/GameManager mode | Android service command; support varies by game | Detect support, apply only when available |
| Refresh-rate override | OEM/display-policy dependent; no validated write permission or active-mode verification | Read-only diagnostics only |
| Device diagnostics | Read-only system interfaces | Implemented |
| Background automation | Adds persistent load and can interfere with normal use | Excluded |

No feature is marked device-verified until tested on Z2352N with AxManager 3.0.0.r509.
