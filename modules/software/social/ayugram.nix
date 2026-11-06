{
  den.aspects.software.social.homeManager =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.ayugram-desktop ];
    };
}
