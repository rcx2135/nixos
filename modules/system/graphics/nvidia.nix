{ den, ... }:
{
  den.aspects.system.graphics.nvidia = {
    includes = [
      (den.batteries.unfree [
        "nvidia-x11"
        "nvidia-settings"
        "nvidia-kernel-modules"
      ])
    ];

    nixos =
      { pkgs, config, ... }:
      {
        environment.systemPackages = with pkgs; [
          btop-cuda

        ];
        hardware.graphics = {
          enable = true;
          enable32Bit = true;

          extraPackages = with pkgs; [
            libva-vdpau-driver
            libvdpau
            libvdpau-va-gl
            vdpauinfo
            libva
            libva-utils
            libglvnd
            mesa
            nvidia-vaapi-driver
          ];
        };

        services.xserver = {
          enable = true;
          videoDrivers = [ "nvidia" ];
        };

        hardware.nvidia = {
          modesetting.enable = true;

          powerManagement.enable = false;
          powerManagement.finegrained = false;

          open = true;

          nvidiaSettings = true;

          package = config.boot.kernelPackages.nvidiaPackages.stable;
        };

        nixpkgs.config = {
          cudaSupport = true;
          nvidia.acceptLicense = true;
        };

        nix.settings = {
          substituters = [
            "https://cache.nixos-cuda.org"
          ];

          trusted-public-keys = [
            "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M="
          ];
        };
      };
  };
}
