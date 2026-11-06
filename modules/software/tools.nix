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
        fastfetch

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

        ffmpeg

      ];
    };
}
