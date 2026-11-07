{
  den.aspects.software.cad = {

    homeManager =
      { pkgs, ... }:
      {
        home.packages = with pkgs; [
          blender
        ];
      };
  };
}
