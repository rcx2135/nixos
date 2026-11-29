{ inputs, ... }:
{
  flake-file.inputs.autolith.url = "github:lambda-symbolics/autolith";

  den.aspects.software.ai.homeManager =
    { pkgs, ... }:
    {
      home.packages = [ inputs.autolith.packages.${pkgs.stdenv.hostPlatform.system}.default ];
    };
}
