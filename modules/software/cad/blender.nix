{ den, ... }:
{
  den.aspects.software.cad = {
    includes = [
      (den.batteries.unfree [
        "blender"
        "cudnn"
        "libcurand"
        "libcusparse"
        "libcusolver"
      ])
    ];

    homeManager =
      { pkgs, ... }:
      {
        home.packages = with pkgs; [
          blender
        ];
      };
  };
}
