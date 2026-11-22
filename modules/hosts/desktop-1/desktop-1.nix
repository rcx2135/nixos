{ den, ... }:
{
  den.hosts.x86_64-linux.desktop-1 = {

  };

  den.aspects.desktop-1 = {

    nixos =
      { pkgs, ... }:
      {
        imports = [ ./_hardware.nix ];
        boot.kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-latest-zen4;

        # nixpkgs.config.allowUnfree = true;
        boot.loader.grub.enable = false;
        boot.loader.systemd-boot.enable = true;
        boot.loader.efi.canTouchEfiVariables = true;
        services.hardware.openrgb.enable = true;
      };

    includes = with den.aspects; [
      den.default
      system.kernel
      system.swap

      system.graphics.nvidia
      system.desktop.themes.darkcold
      system.desktop.xdg
      system.flatpak
      system.compatibility
      system.python
      system.docker
      # system.desktop.xfce
      system.desktop.dwl
      software.browsers
      software.editors
      software.tools
      software.torrent
      software.social
      software.image
      software.media
      software.gaming
      software.ai
      software.mullvad
      software.re
      software.obs
      software.crypto
      system.fido2
      # software.vpn
      software.cad
      #  system.audio.alc897

    ];
  };
}
