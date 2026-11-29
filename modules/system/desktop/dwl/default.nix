{ den, ... }:
{
  den.aspects.system.desktop.dwl = {
    includes = [
      den.aspects.system.desktop.wayland
      den.aspects.software.file.thunar
    ];
    homeManager.programs.waybar = {
      enable = true;
      systemd.enable = true;
      systemd.targets = [ "dwl-session.target" ];
      settings.mainBar = {
        position = "top";
        modules-left = [ "dwl/tags" ];
        modules-center = [ "dwl/window" ];
        modules-right = [
          "memory"
          "clock"
        ];
        "dwl/window".max-length = 70;
      };
    };
    nixos =
      { pkgs, ... }:
      {
        programs.dwl.enable = true;
        programs.dwl.package = pkgs.dwl.overrideAttrs (old: {
          patches = (old.patches or [ ]) ++ [ ./patches/ipc-0.9.patch ];
        });

        environment.systemPackages = [ pkgs.foot ];
      };
  };
}
