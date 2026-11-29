{ den, ... }:
{
  den.aspects.system.desktop.themes.bloated-sway = {
    includes = with den.aspects; [
      system.desktop.sway
      system.desktop.themes.stylix
      software.terminals.alacritty
    ];

    nixos =
      { ... }:
      {
        stylix = {
          enable = true;
          polarity = "dark";

        };
      };

    homeManager =
      { ... }:

      {
        stylix.targets.librewolf.enable = false;

      };
  };
}
