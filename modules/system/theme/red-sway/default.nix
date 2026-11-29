{ den, ... }:
{
  den.aspects.system.desktop.themes.red-sway = {
    includes = with den.aspects; [
      system.desktop.sway
      system.desktop.themes.stylix
      software.terminals.alacritty
    ];

    nixos =
      { lib, pkgs, ... }:
      {
        programs.sway.package = pkgs.swayfx;
        programs.sway.extraSessionCommands = lib.mkAfter ''
          unset WLR_RENDERER
        '';

        stylix = {
          enable = true;
          polarity = "dark";
          opacity.terminal = 0.85;
          style = builtins.readFile ./style.css;


          # maybe hardcode palette instead of having it be calculated off image
          image = ../../../../resources/wallpapers/1763262570466892.jpg;
        };
      };

    homeManager =
      { ... }:

      {
        programs.waybar = {
          enable = true;

          settings.mainBar = {
            layer = "top";
            position = "top";
            modules-left = [ "sway/workspaces" ];
            modules-center = [ "clock" ];
            modules-right = [
              "pulseaudio"
              "tray"
            ];
          };
        };
        wayland.windowManager.sway.config.bars = [
          { command = "waybar"; }
        ];
        stylix.targets.librewolf.enable = false;
        wayland.windowManager.sway.extraConfig = ''
          blur enable
          blur_passes 2
          blur_radius 3
        '';
      };
  };
}
