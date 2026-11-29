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
        fonts.packages = [ pkgs.nerd-fonts.jetbrains-mono ];
        programs.sway.package = pkgs.swayfx;
        programs.sway.extraSessionCommands = lib.mkAfter ''
          unset WLR_RENDERER
        '';

        stylix = {
          enable = true;
          polarity = "dark";
          opacity.terminal = 0.85;


          # maybe hardcode palette instead of having it be calculated off image
          image = ../../../../resources/wallpapers/1763262570466892.jpg;
        };
      };

    homeManager =
      { lib, pkgs, ... }:
      {
        programs.waybar = {
          enable = true;
          style = lib.mkAfter (builtins.readFile ./style.css);

          settings.mainBar = {
            layer = "top";
            position = "top";
            height = 32;
            modules-left = [
              "sway/workspaces"
              "tray"
            ];
            modules-center = [ "clock" ];
            modules-right = [
              "idle_inhibitor"
              "pulseaudio#outputDevice"
              "pulseaudio#inputDevice"
              "backlight"
              "sway/language"
              "memory"
              "network"
              "battery"
            ];

            "sway/workspaces" = {
              format = "{value} {icon}";
              format-icons = {
                focused = "";
                default = "";
                urgent = "";
              };
            };
            tray = {
              icon-size = 21;
              spacing = 10;
            };
            clock = {
              format = "{:%A %H:%M:%S %d/%m/%Y}";
              interval = 1;
              tooltip = false;
            };
            idle_inhibitor = {
              format = "{icon}";
              format-icons = {
                activated = " ";
                deactivated = " ";
              };
              tooltip-format-activated = "Idle inhibitor active";
              tooltip-format-deactivated = "Idle inhibitor not active";
            };
            "pulseaudio#outputDevice" = {
              format = "{icon}  {volume}%";
              format-muted = "󰖁";
              format-icons = {
                headphone = "";
                hands-free = "";
                headset = "";
                phone = "";
                portable = "";
                car = "";
                default = [ "" "" "󰕾" "" ];
              };
              tooltip-format = "{desc}";
              on-click = "${lib.getExe pkgs.pavucontrol} -t 3";
            };
            "pulseaudio#inputDevice" = {
              format = "{format_source}";
              format-source = " {volume}%";
              format-source-muted = "";
              tooltip-format = "{source_desc}";
              on-click = "${lib.getExe pkgs.pavucontrol} -t 4";
            };
            cpu = {
              format = " {usage}% ";
              interval = 1;
            };
            backlight = {
              format = "{icon} {percent}%";
              states = {
                "1" = 86;
                "2" = 71;
                "3" = 56;
                "4" = 41;
                "5" = 26;
                "6" = 11;
                "7" = 0;
              };
              format-icons = [ "" "" "" "󰃞" "󰃝" "󰃟" "󰃠" ];
              interval = 1;
            };
            "sway/language".format = "<span text_transform='uppercase'>{shortDescription}</span>";
            memory = {
              format = " {percentage}%";
              tooltip-format = "Memory: {used}GiB/{total}GiB\nSwap: {swapUsed}GiB/{swapTotal}GiB";
              interval = 1;
            };
            network = {
              interface = "wl*";
              family = "ipv4_6";
              format = "";
              format-wifi = " {signalStrength}%";
              tooltip-format-wifi = "{essid} ({ifname})\n{ipaddr}";
            };
            battery = {
              format = "{icon} {capacity}%";
              format-charging = " {capacity}%";
              format-plugged = "󱘖 {capacity}%";
              format-full = "{icon} Full";
              format-icons = [ "󰂎" "󰁺" "󰁻" "󰁼" "󰁽" "󰁾" "󰁿" "󰂀" "󰂁" "󰂂" "󰁹" ];
              tooltip-format = "{timeTo} {power}W";
            };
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
