#shalalala slopcoded sihit temp

{ ... }:

{
  den.aspects.system.desktop.themes.darkcold = {

    nixos =
      { pkgs, ... }:
      {
        fonts = {
          packages = [ pkgs.terminus_font ];

          fontconfig.defaultFonts = {
            sansSerif = [ "Terminus" ];
            serif = [ "Terminus" ];
            monospace = [ "Terminus" ];
          };
        };
      };

    provides.to-users.homeManager =
      { pkgs, ... }:
      let
        src = pkgs.fetchFromGitHub {
          owner = "originalseed";
          repo = "darkcold";
          rev = "v5.1.0";
          hash = "sha256-oxj+9MP1yYqyVzcc9YkEHJhNYxO0fDOmzKJfsqfSqjs=";
        };

        darkcold = pkgs.runCommand "darkcold-theme" { } ''
          mkdir -p $out/share/themes/DarkCold
          cp -r ${src}/. $out/share/themes/DarkCold/
        '';
      in
      {
        gtk = {
          enable = true;

          theme = {
            name = "DarkCold";
            package = darkcold;
          };

          iconTheme = {
            name = "Papirus-Dark";
            package = pkgs.papirus-icon-theme;
          };
        };

        xfconf = {
          enable = true;

          settings = {
            xsettings = {
              "Net/ThemeName" = "DarkCold";
              "Net/IconThemeName" = "Papirus-Dark";

              "Gtk/FontName" = "Terminus 12";
              "Gtk/MonospaceFontName" = "Terminus 12";
            };

            xfwm4 = {
              "general/title_font" = "Terminus 12";
            };
          };
        };
      };
  };
}
