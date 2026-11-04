{ inputs, ... }:
{
  flake-file.inputs.binary-ninja.url = "github:jchv/nix-binary-ninja";
  den.aspects.software.re = {
    programs.binary-ninja = {
      enable = true;
      package = inputs.binary-ninja.packages.binary-ninja-personal;
    };
  };
}
