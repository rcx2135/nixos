{
  den.aspects.software.social = {


    nixos =
      { pkgs, ... }:
      {
        environment.systemPackages = with pkgs; [
          sic
        ];
      };
  };
}
