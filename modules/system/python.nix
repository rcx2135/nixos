{
  den.aspects.system.python.nixos =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        python3
        uv
      ];
    };
}
