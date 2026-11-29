{ ... }:
{
  den.aspects.system.desktop.wayland = {
    nixos = {
      xdg.portal.wlr.enable = true;
      security.polkit.enable = true;
    };

    homeManager =
      { pkgs, ... }:
      {
        home.packages = with pkgs; [
          wmenu
          grim
          slurp
          satty
          wl-clipboard
          swaylock
          swayidle
          swaybg
        ];

        services.cliphist.enable = true;
        services.mako = {
          enable = true;
          settings = {
            default-timeout = 5000;
            ignore-timeout = true;
          };
        };
      };
  };
}
