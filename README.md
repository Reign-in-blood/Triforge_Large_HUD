# Triforge Large HUD

A work-in-progress Triforge mod to spread the **original Zelda: A Link to the Past HUD** across widescreen layouts without stretching its artwork.

> **Status: scaffolding only.** No HUD repositioning has been implemented or tested yet. Do not distribute this as a working mod.

## Goal

Keep the original pixels and move existing HUD elements (magic, item box, rupees, bombs, arrows, keys, life) to better use 16:9 / 21:9 screens. Default 4:3 presentation must remain unchanged, and the player's manual HUD positioning must be respected.

## Development

- Windows, .NET 9 SDK or newer (target framework remains net9.0), and Triforge installed and launched at least once with your own legally obtained game data.
- Install the official mod template if desired (not required: this repository includes its official build targets and setup script).
- From the repository root: `dotnet build src/TriforgeLargeHUD/TriforgeLargeHUD.csproj`.
- First build prompts for the installation folder containing `Triforge.exe`. Alternatively add `-p:TriforgeGame=PATH_TO_GAME_DIRECTORY`.
- Use `dotnet run --project src/TriforgeLargeHUD/TriforgeLargeHUD.csproj` to launch a debug game and panel.
- Once implemented and tested, publish with `dotnet publish src/TriforgeLargeHUD/TriforgeLargeHUD.csproj -p:PublishProfile=Triforge`.

The official template creates a local `.triforge/` directory, which can include a copy of the user's game. **Never commit or share it.** Neither ROMs nor extracted Zelda game files belong in this repository.

## Repository layout

- `src/TriforgeLargeHUD/`: C# mod project and the upstream ModKit build files.
- `docs/`: behavior specification, research and test checklist.
- `AGENTS.md`: working rules for future AI or human contributors.
- `.gitignore`: build, local game data, packages, IDE, and sensitive files.

## Verified API surface

The official Triforge API documents `Game.Ui.Hud.SetPart(HudPart part, int dx, int dy, bool hidden)`, `PlaceOf(HudPart)`, `PartArea(HudPart)`, and `ResetParts()`. The `HudPart` enum contains `MagicMeter`, `ItemBox`, `Rupees`, `Bombs`, `Arrows`, `Keys`, and `Life`. **Actual adaptive positioning and the handling of user moves require investigation.** See `docs/HUD-DESIGN.md`.

## References

- [Official getting started guide](https://github.com/Lejiww/Triforge/blob/main/docs/wiki/Getting-Started.md)
- [Official mod template](https://github.com/Lejiww/Triforge/tree/main/tools/ModTemplate)
- [Example mod](https://github.com/Lejiww/Triforge/tree/main/mods/SmallQuest)
- [HudDrawings API](https://github.com/Lejiww/Triforge/blob/main/docs/wiki/HudDrawings.md)
- [HudPart API](https://github.com/Lejiww/Triforge/blob/main/docs/wiki/HudPart.md)
