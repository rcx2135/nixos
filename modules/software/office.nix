{
  den.aspects.software.office.nixos =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        libreoffice


      ];
    };
}
