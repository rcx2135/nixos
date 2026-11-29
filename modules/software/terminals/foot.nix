{
  den.aspects.software.terminals.foot =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        foot

      ];
    };
}
