{
  den.aspects.software.crypto.nixos =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        bisq2
        electrum
      ];
    };
}
