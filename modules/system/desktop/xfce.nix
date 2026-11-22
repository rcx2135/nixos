{ den, ... }:
{
  den.aspects.system.desktop.xfce = {
    includes = [ den.aspects.software.file.thunar ];
    nixos =
      { pkgs, ... }:
      {
        environment.systemPackages = [
          pkgs.xfce4-clipman-plugin
        ];
        services.xserver.enable = true;
        services.xserver.desktopManager.xfce.enable = true;
        services.xserver.displayManager.lightdm.enable = true;
        services.displayManager.defaultSession = "xfce";

      };
  };
}
