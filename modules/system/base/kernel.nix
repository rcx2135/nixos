{ inputs, ... }:
{
  flake-file.inputs.nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";

  den.aspects.system.kernel = {
    nixos =
      { pkgs, lib, ... }:
      {
        nixpkgs.overlays = [ inputs.nix-cachyos-kernel.overlays.pinned ];

        boot.kernelPackages = lib.mkDefault pkgs.linuxPackages_latest;

        nix.settings.extra-substituters = [ "https://cache.xinux.uz" ];
        nix.settings.trusted-public-keys = [
          "cache.xinux.uz:BXCrtqejFjWzWEB9YuGB7X2MV4ttBur1N8BkwQRdH+0="
        ];
      };
  };
}
