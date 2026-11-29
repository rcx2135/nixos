#slopped up theme by astra, should be rewritten.
# perhaps stop vendoring our own shit too
#xcfce only
#
{ den, ... }:

{
  den.aspects.system.desktop.themes.darkcold-xfce = {

    includes = with den.aspects; [
      system.desktop.xfce
    ];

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
        # Source: https://github.com/originalseed/darkcold/tree/v5.1.0
        src = ../../../resources/darkcold/darkcold;

        darkcold = pkgs.runCommand "darkcold-theme" { } ''
          mkdir -p $out/share/themes/DarkCold
          cp -r ${src}/. $out/share/themes/DarkCold/
        '';

        # Source: https://github.com/originalseed/kvdarkcold/tree/6d0bdcbbaea2822ee6f021ba6b6a766caf997f77
        kvdarkcold = ../../../resources/darkcold/kvdarkcold;

        # Source: https://api.opendesktop.org/ocs/v1/content/download/2049257/1 (Fekete.tar.xz)
        feketeSrc = ../../../resources/darkcold/Fekete.tar.xz;
        fekete = pkgs.runCommand "fekete-icons" { nativeBuildInputs = [ pkgs.gtk3 ]; } ''
          mkdir -p $out/share/icons
          tar -xf ${feketeSrc} -C $out/share/icons
          theme="$out/share/icons/Fekete"
          # Preserve valid aliases before removing names GTK's cache validator rejects.
          for icon in apps/scalable/{as-icon,ccc_large,face-time,as-powered}.svg mimetypes/scalable/authors.svg; do
            cp --remove-destination "$(readlink -f "$theme/$icon")" "$theme/$icon"
          done
          LC_ALL=C find "$theme" -depth -name '*[![:graph:]]*' -exec rm -rf -- {} +
          gtk-update-icon-cache --ignore-theme-index "$theme"
        '';

        # Source: https://api.opendesktop.org/ocs/v1/content/download/999984/1 (Obsidian.tar.bz2)
        obsidianSrc = ../../../resources/darkcold/Obsidian.tar.bz2;
        obsidian = pkgs.runCommand "obsidian-cursors" { } ''
          mkdir -p $out/share/icons
          tar -xf ${obsidianSrc} -C $out/share/icons
        '';
      in
      {
        qt = {
          enable = true;
          platformTheme.name = "gtk3";
          style.name = "kvantum";
        };

        xdg.configFile = {
          "Kvantum/KvDarkCold".source = "${kvdarkcold}/KvDarkCold";
          "Kvantum/kvantum.kvconfig".text = ''
            [General]
            theme=KvDarkCold
          '';
        };

        home.pointerCursor = {
          enable = true;
          name = "Obsidian";
          package = obsidian;
          size = 24;
          gtk.enable = true;
          x11.enable = true;
        };

        gtk = {
          enable = true;

          theme = {
            name = "DarkCold";
            package = darkcold;
          };

          iconTheme = {
            name = "Fekete";
            package = fekete;
          };
        };

        xfconf = {
          enable = true;

          settings = {
            xsettings = {
              "Net/ThemeName" = "DarkCold";
              "Net/IconThemeName" = "Fekete";
              "Gtk/CursorThemeName" = "Obsidian";
              "Gtk/CursorThemeSize" = 24;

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
