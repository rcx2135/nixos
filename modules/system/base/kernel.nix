{ inputs, ... }:
{
  flake-file.inputs.nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";

  den.aspects.system.kernel = {
    nixos =
      { pkgs, lib, ... }:
      {
        nixpkgs.overlays = [ inputs.nix-cachyos-kernel.overlays.pinned ];

        boot.kernelPackages = lib.mkDefault pkgs.linuxPackages_latest;

        nix.settings.extra-substituters = [ "https://cache.lantian.pub/lantian" ];
        nix.settings.trusted-public-keys = [
          "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ="
        ];
      };
  };
}
