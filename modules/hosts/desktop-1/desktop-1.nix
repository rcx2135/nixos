{ den, ... }:
{
  den.hosts.x86_64-linux.desktop-1 = {

  };

  den.aspects.desktop-1 = {

    homeManager.wayland.windowManager.sway.config.output = {
        "DP-1" = {
          mode = "1920x1080@143.855Hz";

        };
      };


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

      system.desktop.xdg
      system.flatpak
      system.compatibility
      system.python
      system.docker
      # system.desktop.xfce
      # system.desktop.themes.darkcold-xfce
      system.desktop.sway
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
      software.office
      software.file.thunar
      software.crypto
      system.fido2
      # software.vpn
      software.cad
      #  system.audio.alc897

    ];
  };
}
