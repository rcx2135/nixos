{
  den.aspects.system.desktop.xfce = {
    nixos =
      { pkgs, ... }:
      {
        environment.systemPackages = [
          pkgs.xfce4-clipman-plugin
          pkgs.xarchiver
        ];
        programs.thunar.enable = true;
        programs.thunar.plugins = with pkgs; [
          thunar-archive-plugin
        ];
        services.xserver.enable = true;
        services.xserver.desktopManager.xfce.enable = true;
        services.xserver.displayManager.lightdm.enable = true;
        services.displayManager.defaultSession = "xfce";

      };
  };
}
