{ den, ... }:
{
  den.aspects.system.desktop.themes.minimal-sway = {
    includes = with den.aspects; [
      system.desktop.sway
      system.desktop.themes.stylix
      software.terminals.foot
    ];

    nixos =
      { pkgs, ... }:
      let
        font = {
          package = pkgs.courier-prime;
          name = "Courier Prime";
        };
      in
      {
        stylix = {
          enable = true;
          polarity = "light";

          image = pkgs.runCommand "minimal-wallpaper.png" { nativeBuildInputs = [ pkgs.imagemagick ]; } ''
            magick ${../../../resources/wallpapers/nophono.png} \
              -colorspace Gray -auto-level -ordered-dither o8x8 $out
          '';

          base16Scheme = {
            base00 = "ffffff";
            base01 = "f2f2f2";
            base02 = "d9d9d9";
            base03 = "808080";
            base04 = "404040";
            base05 = "000000";
            base06 = "000000";
            base07 = "000000";
            base08 = "800000";
            base09 = "000000";
            base0A = "000000";
            base0B = "000000";
            base0C = "000000";
            base0D = "000000";
            base0E = "000000";
            base0F = "800000";
          };

          fonts = {
            monospace = font;
            sansSerif = font;
            serif = font;
            sizes = {
              terminal = 11;
              desktop = 11;
              applications = 11;
              popups = 11;
            };
          };
        };
      };

    homeManager =
      { config, lib, ... }:
      let
        c = config.lib.stylix.colors;
        h = c.withHashtag;
        font = config.stylix.fonts.monospace.name;
      in
      {
        stylix.targets.librewolf.enable = false;

        programs.foot.settings."colors-light" = {
          regular0 = lib.mkForce c.base05;
          cursor = "${c.base00} ${c.base08}";
        };

        programs.i3status = {
          enable = true;
          enableDefault = false;
          general = {
            colors = false;
            interval = 5;
            output_format = "i3bar";
          };
          modules = {
            "memory" = {
              position = 1;
              settings.format = "ram %used";
            };
            "volume master" = {
              position = 2;
              settings = {
                format = "vol %volume";
                format_muted = "vol mute";
                device = "pulse";
              };
            };
            "tztime local" = {
              position = 3;
              settings.format = "%-I:%M %P";
            };
          };
        };

        wayland.windowManager.sway.config = {
          window = {
            border = 1;
            titlebar = true;
          };
          floating = {
            border = 1;
            titlebar = true;
          };
          gaps.inner = 8;

          menu = "wmenu-run -f '${font} 11' -N ${c.base00} -n ${c.base05} -M ${c.base05} -m ${c.base00} -S ${c.base05} -s ${c.base00}";

          bars = [
            {
              position = "top";
              statusCommand = "${config.programs.i3status.package}/bin/i3status";
              fonts = {
                names = [ font ];
                size = 11.0;
              };
              extraConfig = ''
                separator_symbol " | "
              '';
              colors = {
                background = h.base00;
                statusline = h.base05;
                separator = h.base03;
                focusedWorkspace = {
                  background = h.base05;
                  border = h.base05;
                  text = h.base00;
                };
                activeWorkspace = {
                  background = h.base02;
                  border = h.base02;
                  text = h.base05;
                };
                inactiveWorkspace = {
                  background = h.base00;
                  border = h.base00;
                  text = h.base03;
                };
                urgentWorkspace = {
                  background = h.base08;
                  border = h.base08;
                  text = h.base00;
                };
                bindingMode = {
                  background = h.base08;
                  border = h.base08;
                  text = h.base00;
                };
              };
            }
          ];
        };
      };
  };
}
