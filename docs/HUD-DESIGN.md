# HUD design and implementation notes

## Problem

Triforge expands the world horizontally in 16:9, but the original top-of-screen HUD can remain clustered within the legacy 4:3 area. The goal is to **redistribute original HUD elements**, not scale or replace their art.

## Scope

- Baseline 4:3: original behavior untouched.
- 16:9: use extra side space for HUD groups while preserving pixel size and legibility.
- 21:9: later extension, with collision and safe-margin checks.
- Window and fullscreen changes: recalculate where supported, without overriding user customizations.

## Verified official API

`Game.Ui.Hud.SetPart(HudPart part, int dx, int dy, bool hidden)` moves an original HUD part by offsets in 8-pixel tiles.
`Game.Ui.Hud.PlaceOf(HudPart part)` reports the currently displayed location in game pixels, including native widescreen or player positioning.
`Game.Ui.Hud.PartArea(HudPart part)` returns the built-in layout area in 8-pixel tiles.
`Game.Ui.Hud.ResetParts()` restores the game's layout and must not be used indiscriminately.

`HudPart` values: `MagicMeter`, `ItemBox`, `Rupees`, `Bombs`, `Arrows`, `Keys`, `Life`.

See: https://github.com/Lejiww/Triforge/blob/main/docs/wiki/HudDrawings.md

## Open engineering questions

1. Is a native 'Spread HUD' setting already provided elsewhere? If so, prefer that configuration.
2. How is viewport width exposed publicly? Is there a stable resolution-change / widescreen event?
3. Do player-authored HUD movements persist across `SetPart` calls? Which values are baseline and which are user overrides?
4. Do HUD parts overlap in 21:9, when transitioning indoors, or when some counters are hidden?
5. Is the HUD positioned per screen, per game profile, or per save file?

## Proposed strategy (not implemented)

- Inspect source around the native HUD layout and the 'Move the HUD' settings UI.
- Implement opt-in placement with integer 8-pixel offsets and width-aware safe margins.
- Do not repeatedly call `SetPart` every frame without a demonstrated need.
- Respect user overrides, including after resizing.
- Keep an explicit rollback path and document how to restore defaults.

No hardcoded offsets are approved before visual testing in a real running game.
