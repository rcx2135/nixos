{ den, ... }:
{
  den.hosts.x86_64-linux.desktop-1 = {

  };

  den.aspects.desktop-1 = {

    homeManager.wayland.windowManager.sway.config.output = {
      "ASUSTek COMPUTER INC XG27AQWMG W6LMTF080773" = {
        mode = "2560x1440@279.961Hz";
        pos = "1920 -230";
        hdr = "on";
        scale = "1.25";
        scale_filter = "smart";
      };
      "Microstep MSI MAG241C 0x000000F9" = {
        mode = "1920x1080@143.855Hz";
        pos = "0 0";
      };
    };

    nixos =
      { pkgs, ... }:
      {
        imports = [ ./_hardware.nix ];
        programs.sway.extraSessionCommands = ''
          export WLR_RENDERER=vulkan
        '';
        boot.kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-latest-zen4;
        networking.hostName = "desktop-1";
        # nixpkgs.config.allowUnfree = true;
        boot.loader.grub.enable = false;
        boot.loader.systemd-boot.enable = true;
        boot.loader.efi.canTouchEfiVariables = true;
        services.hardware.openrgb.enable = true;
        boot.kernelModules = [ "ntsync" ];

      };

    includes = with den.aspects; [
      den.default
      system.kernel
      system.swap
      system.tmp
      system.graphics.nvidia

      system.desktop.xdg
      system.flatpak
      system.compatibility
      system.python
      system.docker
      # system.desktop.xfce
      # system.desktop.themes.darkcold-xfce
      (system.desktop.themes.minimal-sway or system.desktop.sway)
      software.browsers
      software.editors
      software.tools
      software.torrent
      software.social
      software.image
      software.media
      software.gaming
      software.ai
      software.git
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
