{
  den.aspects.software.torrent.nixos =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        qbittorrent
      ];
    };
}
