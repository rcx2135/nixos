{
  den.aspects.software.obs.nixos =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        obs-studio


      ];
    };
}
