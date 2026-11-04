{ den, ... }:
{
  den.aspects.software.media = {
    includes = [
      (den.batteries.unfree [
        "stremio-linux-shell"
      ])
    ];

    nixos =
      { pkgs, ... }:
      {
        environment.systemPackages = with pkgs; [
          mpv
          stremio-linux-shell
        ];
      };
  };
}
