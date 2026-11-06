{
  den.aspects.software.social.homeManager =
    { pkgs, ... }:
    {
      home.packages = [
        pkgs.stoat-desktop
      ];
    };
}
