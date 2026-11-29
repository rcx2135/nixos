{
  den.aspects.system.desktop.xdg = {
    homeManager =
      { config, ... }:
      let
        home = config.home.homeDirectory;
      in
      {

        xdg.configFile."xfce4/helpers.rc".text = ''
           TerminalEmulator=${if config.programs.alacritty.enable then "alacritty" else "foot"}
         '';

        xdg.userDirs = {
          enable = true;
          createDirectories = true;

          download = "${home}/downloads";
          documents = "${home}/documents";
          pictures = "${home}/media/images";
          music = "${home}/media/music";
          videos = "${home}/media/video";
          # projects = "${home}/projects";

          desktop = "${home}/desktop";
          templates = "${home}/templates";
          publicShare = "${home}/public";
        };
      };

    nixos =
      { pkgs, ... }:
      {
        xdg = {
          portal = {
            enable = true;
            xdgOpenUsePortal = true;

            config.common.default = [ "gtk" ];

            extraPortals = [
              pkgs.xdg-desktop-portal-gtk
            ];
          };

        };
      };
  };
}
