{
  den.aspects.software.media.nixos =
    { pkgs, ... }:
    {
      environment.systemPackages = [
        (pkgs.mpv.override {
          scripts = [ pkgs.mpvScripts.webtorrent-mpv-hook ];
        })
      ];
    };
}
