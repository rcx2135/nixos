{
  den.aspects.software.tools.nixos =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        git
        wget
        tree
        zip
        ripgrep
        unzip
        unrar-free
        fastfetch
        gh
        yt-dlp

        nodejs_22

        gnumake
        pkgsCross.aarch64-multiplatform.stdenv.cc
        (pkgsCross.mingwW64.stdenv.cc.override {
          nixSupport.cc-ldflags = "-L${pkgsCross.mingwW64.windows.mcfgthreads}/lib";
        })

        # nix shi
        comma
        home-manager
        nh
        nix-index
        nix-output-monitor
        nix-prefetch
        nvd
        nil
        nixd
        nixfmt


        gcc
        cmake
        meson

        ffmpeg
        imagemagick

        usbutils

      ];
    };
}
