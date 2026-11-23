{
  den.aspects.system.desktop.sway = {

    nixos =
      { pkgs, ... }:
      {
        programs.sway = {
          enable = true;
          wrapperFeatures.gtk = true;

        };

        xdg.portal = {
          enable = true;
          wlr.enable = true;
          extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
        };

      };

    homeManager =
      {
        pkgs,
        lib,
        inputs,
        config,
        ...
      }:
      let
        mod = config.wayland.windowManager.sway.config.modifier;
      in
      {
        home.packages = with pkgs; [
          swaylock
          swayidle
          swaybg
          foot
          wmenu
          grim
          slurp
          satty
          wl-clipboard
        ];

        services.cliphist.enable = true;
        services.mako.enable = true;

        wayland.windowManager.sway = {
          enable = true;
          package = null;
          # temp should move some of this to themes
          config = {
            modifier = "Mod4";
            terminal = "foot";
            menu = "wmenu-run";

            input."type:pointer" = {
              accel_profile = "flat";
              pointer_accel = "0";
            };

            window = {
              border = 0;
              titlebar = false;
            };
            floating = {
              border = 0;
              titlebar = false;
            };
            output."*".bg = "${../../../resources/wallpapers/nophono.png} fill";

            bars = [
              {
                position = "top";
                statusCommand = "while date +'%Y-%m-%d %X NOPHONO CARES'; do sleep 1; done";
              }
            ];

            keybindings = lib.mkOptionDefault {
              "${mod}+Shift+s" = "exec grim -g \"$(slurp)\" - | wl-copy";
              "${mod}+v" = "exec cliphist list | wmenu -l 10 | cliphist decode | wl-copy";
            };
          };
        };
      };
  };
}
