# AGENTS.md — Triforge Large HUD

## Objective and current state

This repository is for a **widescreen-aware repositioning mod for the existing Triforge HUD**, not a replacement UI and not a fork of the game engine. The repository currently contains a buildable-intended **project skeleton only**; no HUD behavior is implemented or validated.

## Working rules

1. Read `README.md`, `docs/HUD-DESIGN.md` and `docs/TEST-PLAN.md` before making changes.
2. Verify all C# API calls against the **current official Triforge source/docs**; do not assume older guides or remembered API names remain correct. Useful references: `Lejiww/Triforge/docs/wiki/HudDrawings.md`, `HudPart.md`, `Mod.md`, and `tools/ModTemplate`.
3. Prefer supported `Triforge.Api` calls. Do not edit or patch the Triforge engine, use reflection into private internals, or replace original assets unless the public API is insufficient and the owner explicitly approves a change of approach.
4. Keep source divided by responsibility; avoid premature abstractions. C# and comments in English. Player-facing copy in English by default. Keep code changes small and testable.
5. Preserve **4:3** exactly as the baseline; target 16:9 first and 21:9 afterward. Never stretch art or change game-world coordinates.
6. Respect the player's manual HUD layout. Inspect how `SetPart`, `ResetParts` and `PlaceOf` interact with saved settings before automatically moving the original HUD. Never continuously reset manually moved parts.
7. Investigate viewport/resolution events and behavior across fullscreen, windowed, and resolution changes. Avoid guessing offsets and do not claim dynamic 16:9 support until verified in-game.
8. Treat `Triforge.Mod.targets` and `Triforge.Setup.ps1` as **upstream-derived**: do not edit casually; update them only with source-version tracking and a documented reason.
9. Run `dotnet build` and manual HUD tests when tools are available. If validation cannot be run, explicitly report `not tested` rather than claiming success.
10. Never commit ROMs, extracted game content, `.triforge/`, save data, credentials, personal filesystem paths, local game binaries, or compiled `.tfmod` artifacts. Check `git status` / changed paths before committing.
11. Do not introduce new runtime dependencies or GitHub Actions that fetch proprietary game data. Favor the official Triforge packaging process.
12. Maintain `docs/TEST-PLAN.md` and update `README.md` when behavior or installation changes. Use meaningful commits and preserve backwards compatibility of the mod `Id` once publicly released.

## Useful API research

- `Game.Ui.Hud.SetPart(HudPart, dx, dy, hidden)`: moves base HUD parts in **8-pixel tile** offsets.
- `Game.Ui.Hud.PlaceOf(HudPart)`: current location, including widescreen and user adjustments.
- `Game.Ui.Hud.PartArea(HudPart)`: baseline tile area.
- `Game.Ui.Hud.ResetParts()`: resets layout; do not call without accounting for player settings.
- The wide game view can use coordinates below 0 or above 256; verify how limits and manual changes behave before making assignments.

## Next implementation steps

1. Compile the neutral skeleton with the user's local Triforge installation.
2. Locate the native automatic widescreen HUD layout and manual move-settings logic in Triforge source.
3. Confirm whether the desired automatic layout is missing, or whether the existing 'Move the HUD' option already covers it.
4. Implement a minimal opt-in layout using only the verified public APIs; test baseline and manual-move preservation.
5. Add 21:9 / live window-resize only after 16:9 behavior is stable.
