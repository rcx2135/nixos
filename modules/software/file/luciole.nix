{ inputs, ... }:
{
  flake-file.inputs.luciole.url = "github:noctalia-dev/luciole";

  den.aspects.software.file.luciole.nixos =
    { config, pkgs, ... }:
    {
      imports = [ inputs.luciole.nixosModules.default ];

      programs.luciole.enable = true;
      services.gvfs.enable = true;

      xdg.portal = {
        extraPortals = [
          config.programs.luciole.package
          pkgs.xdg-desktop-portal-gtk
        ];
        config = {
          common."org.freedesktop.impl.portal.FileChooser" = [ "luciole" "gtk" ];
          sway."org.freedesktop.impl.portal.FileChooser" = [ "luciole" "gtk" ];
        };
      };
    };
}
