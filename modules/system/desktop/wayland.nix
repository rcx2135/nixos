{ ... }:
{
  den.aspects.system.desktop.wayland = {
    nixos =
      { config, pkgs, ... }:
      {
        xdg.portal.wlr.enable = true;
        xdg.portal.wlr.settings.screencast = {
          chooser_type = "simple";
          chooser_cmd = "${pkgs.slurp}/bin/slurp -f %o -or";
        };
        security.polkit.enable = true;

        services.greetd = {
          enable = true;
          useTextGreeter = true;
          settings.default_session.command = "${pkgs.tuigreet}/bin/tuigreet --remember-session --sessions ${config.services.displayManager.sessionData.desktops}/share/wayland-sessions";
        };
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
