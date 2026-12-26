using Triforge.Api;

namespace TriforgeLargeHUD;

/// <summary>
/// Bootstrap only. Widescreen HUD layout logic will be implemented after
/// verifying the original HUD's runtime layout and player overrides.
/// </summary>
public sealed class TriforgeLargeHUDMod : Mod
{
    public override string Id => "TriforgeLargeHUD";
    public override string Name => "Triforge Large HUD";
    public override Version Version => new(0, 1, 0);
    public override string Author => "Reign-in-blood";
    public override string Description => "Widescreen HUD layout experiment (not implemented yet).";
    public override string Website => "https://github.com/Reign-in-blood/Triforge_Large_HUD";

    public override void LoadServer(ModServer server)
    {
        // Client-side display only: nothing needs to be synchronized.
    }

    public override void Load(ModContext context)
    {
        context.Log("Large HUD skeleton loaded. No HUD layout changes are active.");
    }
}
