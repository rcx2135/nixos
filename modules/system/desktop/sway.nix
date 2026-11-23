{
  den.aspects.system.desktop.sway = {

    nixos =
      { pkgs, ... }:
      {
        programs.sway = {
          enable = true;
          wrapperFeatures.gtk = true;
          extraPackages = with pkgs; [
            swaylock
            swayidle
            swaybg
            foot
            wmenu
            grim
            slurp
            wl-clipboard
            mako
          ];
        };

        xdg.portal = {
          enable = true;
          wlr.enable = true;
        };

        # Optional: simple login screen that starts sway
        services.greetd = {
          enable = true;
          settings.default_session.command = "${pkgs.greetd.tuigreet}/bin/tuigreet --time --cmd sway";
        };
      };
  };
}
