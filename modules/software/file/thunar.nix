{
  den.aspects.software.file.thunar.nixos =
    { pkgs, ... }:
    {
      programs.thunar.enable = true;
      programs.thunar.plugins = [ pkgs.thunar-archive-plugin ];

      environment.systemPackages = with pkgs; [
        xarchiver

      ];

      services.gvfs.enable = true;
      services.tumbler.enable = true;
    };
}
