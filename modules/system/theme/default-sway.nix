{ den, ... }:
{
  den.aspects.system.desktop.themes.default-sway = {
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



        };
      };

    homeManager =
      { ... }:

      {
        stylix.targets.librewolf.enable = false;
        wayland.windowManager.sway.extraConfig = ''
          blur enable
          blur_passes 2
          blur_radius 3
        '';
      };
  };
}
