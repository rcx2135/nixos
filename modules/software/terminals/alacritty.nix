{
  den.aspects.software.terminals.alacritty =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        alacritty

      ];
    };
}
