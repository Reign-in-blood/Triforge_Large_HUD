# Manual test plan

**Status: not executed.** Run with a legitimate game installation and a test save.

| Scenario | Expected behavior | Result |
|---|---|---|
| Build mod using .NET 9 | Successful build with official ModKit files | Not tested |
| Debug launch, mod enabled | Starts and logs a single startup message | Not tested |
| 4:3 default HUD | Identical to unmodded Triforge | Not tested |
| 16:9 default HUD | Original parts use wide space, no stretching or overlaps | Not implemented |
| 21:9 default HUD | Layout fits expanded width | Not implemented |
| Window resize | Stable layout with no flicker or drift | Not implemented |
| Fullscreen toggle | Stable layout | Not implemented |
| Player uses Move the HUD | Manual positions remain respected | Not implemented |
| Disable/uninstall mod | Native HUD restored without save damage | Not implemented |
| Open inventory, map and dialogs | No interference with menus | Not implemented |

Before release: test all relevant layouts, inspect Triforge logs, and compare screenshots with a vanilla game. Never use real saves for first experiments.
