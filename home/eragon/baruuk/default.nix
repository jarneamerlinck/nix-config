{
  pkgs,
  inputs,
  ...
}:
{
  imports = [
    ../base
    ../features/desktop/sway/noctalia
    ../features/cli/aws.nix

    # Apps
    ../features/applications/base
    ../features/applications/media
    ../features/applications/base/proton.nix
    ../features/applications/base/dolphin.nix
    ## Productivity
    ../features/applications/productivity/krita.nix
    ../features/applications/productivity/onlyoffice.nix
    ../features/applications/productivity/obsidian.nix
    ../features/applications/productivity/audio_editing.nix
    ## Socials
    ../features/applications/socials/discord.nix
    ## Media
    ../features/applications/media/haruna.nix
    ## Cyber
    ../features/applications/cyber/default.nix
    ../features/applications/cyber/analysis
    ../features/applications/cyber/exploration/nmap-desktop.nix
    ## Games
    ../features/applications/games/prism-launcher.nix
  ];

  stylix.image = "${pkgs.wallpapers.star-trails-5k-i0-16-10}";
  home.pointerCursor.enable = true;
  stylix.cursor = {
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Ice";
    size = 24;
  };

  monitors = [
    {
      name = "BOE NV122WUM-N42 Unknown";
      width = 1920;
      height = 1200;
      workspace = "1";
      primary = true;
      x = 0;
      y = 0;
    }
    {
      name = "Microstep MAG 27CQ6F CD9M275204513";
      width = 2560;
      height = 1600;
      refreshRate = 144;
      workspace = "2";
      primary = false;
      x = 1920;
      y = 0;
    }
    {
      name = "Microstep MAG 27CQ6F CD9M275203628";
      width = 2560;
      height = 1600;
      refreshRate = 144;
      workspace = "3";
      primary = false;
      x = 1920 + 2560;
      y = 0;
    }
  ];

}
