{ inputs, ... }:
{
  flake-file.inputs.sable.url = "git+https://git.sable.moe/SableClient/sable-next";

  den.aspects.software.social.homeManager =
    { pkgs, ... }:
    {
      home.packages = [ inputs.sable.packages.${pkgs.stdenv.hostPlatform.system}.sable-desktop ];
    };
}
