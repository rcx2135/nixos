{ den, ... }:
{
  den.aspects.system.desktop.sway = {
    includes = [ den.aspects.system.desktop.wayland ];

    nixos.programs.sway = {
      enable = true;
      wrapperFeatures.gtk = true;
      extraOptions = [ "--unsupported-gpu" ];
    };

    homeManager =
      {
        pkgs,
        lib,
        config,
        ...
      }:
      let
        mod = config.wayland.windowManager.sway.config.modifier;
      in
      {
        home.packages = [ pkgs.foot ];

        wayland.windowManager.sway = {
          enable = true;
          package = null;
          # temp should move some of this to themes
          config = {
            modifier = "Mod4";
            defaultWorkspace = "workspace number 1";
            terminal = lib.mkDefault "foot";
            menu = lib.mkDefault "wmenu-run";

            input."type:pointer" = {
              accel_profile = "flat";
              pointer_accel = "0";
            };

            window = {
              border = lib.mkDefault 0;
              titlebar = lib.mkDefault false;
            };
            floating = {
              border = lib.mkDefault 0;
              titlebar = lib.mkDefault false;
            };
            output."*".bg = lib.mkDefault "${../../../resources/wallpapers/nophono.png} fill";

            bars = lib.mkDefault [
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
