{ inputs, ... }:
{
  flake-file.inputs.luciole.url = "github:noctalia-dev/luciole";

  den.aspects.software.file.luciole.nixos = {
    nixos =
      { pkgs, lib, ... }:
      {
        environment.systemPackages = with pkgs; [
          luciole

        ];
         services.gvfs.enable = true;
      };
  };
}
