{  ... }: {

  den.aspects.system.compatibility.nixos = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      wine64
      wineWow64Packages.full
      appimage-run

    ];


    programs.appimage = {
      enable = true;
      binfmt = true;
    };
  };
}
