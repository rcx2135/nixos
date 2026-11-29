{ ... }: {

  den.aspects.system.compatibility.nixos = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      wineWow64Packages.full
      appimage-run

    ];

    programs.appimage = {
      enable = true;
      binfmt = true;
    };
  };
}
