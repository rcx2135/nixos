{ den, ... }:
{

  den.aspects.software.gaming = {
    includes = [
      (den.batteries.unfree [
        "steam"
        "steam-unwrapped"
      ])
    ];

    nixos =
      { pkgs, ... }:
      {
        programs.steam = {
          enable = true;
          extraCompatPackages = [
            pkgs.proton-ge-bin
          ];
          extraPackages = with pkgs; [
            webkitgtk_4_1
            sqlite
            gst_all_1.gst-plugins-base
          ];
        };

        hardware.graphics.enable32Bit = true;
      };
  };
}
