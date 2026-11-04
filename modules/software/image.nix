{
  den.aspects.software.image = {

    homeManager =
      { pkgs, ... }:
      {
        home.packages = with pkgs; [
          gimp
        ];
      };
  };
}
