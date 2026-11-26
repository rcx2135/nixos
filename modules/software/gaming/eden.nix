{
  den.aspects.software.gaming.nixos =
    { pkgs, ... }:
    {
      environment.systemPackages = [ pkgs.eden ];
    };
}
