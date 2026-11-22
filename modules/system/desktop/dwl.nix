{ den, ... }:
{
  den.aspects.system.desktop.dwl = {
    includes = [ den.aspects.software.file.thunar ];
    homeManager.programs.waybar = {
      enable = true;
      systemd.enable = true;
      systemd.targets = [ "dwl-session.target" ];
      settings.mainBar.modules-right = [ "memory" "clock" ];
    };
    nixos =
      { pkgs, ... }:
      {
        programs.dwl.enable = true;
        environment.systemPackages = with pkgs; [ foot wmenu ];
      };
  };
}
