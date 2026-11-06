{ inputs, ... }:
{
  flake-file.mocktail.url = "github:komaruworld/mocktail";

  den.aspects.software.gaming.homeManager =
    { pkgs, ... }:
    {
      home.packages = [
        inputs.mocktail.packages.${pkgs.stdenv.hostPlatform.system}.default
      ];
    };
}
