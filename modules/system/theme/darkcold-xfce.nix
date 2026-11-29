#slopped up theme by astra, should be rewritten.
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
        src = pkgs.fetchFromGitHub {
          owner = "originalseed";
          repo = "darkcold";
          rev = "055f6d777298d9d1668f185bebbd8bc8ab826457"; # v5.1.0
          hash = "sha256-oxj+9MP1yYqyVzcc9YkEHJhNYxO0fDOmzKJfsqfSqjs=";
        };

        darkcold = pkgs.runCommand "darkcold-theme" { } ''
          mkdir -p $out/share/themes/DarkCold
          cp -r ${src}/. $out/share/themes/DarkCold/
        '';

        kvdarkcold = pkgs.fetchFromGitHub {
          owner = "originalseed";
          repo = "kvdarkcold";
          rev = "6d0bdcbbaea2822ee6f021ba6b6a766caf997f77";
          hash = "sha256-P2XwrQcWF9GbQuaO3KwL3LtG0+ZCyTQA9amzxK/soK4=";
        };

        # OpenDesktop returns XML with a temporary download URL, not the archive itself.
        fetchOpenDesktop =
          {
            id,
            name,
            hash,
          }:
          pkgs.fetchurl {
            inherit name hash;
            url = "https://api.opendesktop.org/ocs/v1/content/download/${id}/1";
            downloadToTemp = true;
            postFetch = ''
              url=$(${pkgs.libxml2.bin}/bin/xmllint --xpath 'string(/ocs/data/content/downloadlink)' "$downloadedFile")
              curl --fail --location --retry 3 --proto '=https' --proto-redir '=https' \
                --cacert ${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt "$url" -o "$out"
            '';
          };

        feketeSrc = fetchOpenDesktop {
          id = "2049257";
          name = "Fekete.tar.xz";
          hash = "sha256-El0D03AVfLEnNUA5+nifcedRpuN/ec38sDPdBUdfEP8=";
        };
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

        obsidianSrc = fetchOpenDesktop {
          id = "999984";
          name = "Obsidian.tar.bz2";
          hash = "sha256-PTj+h19v6ui3dy4Cz9pTD89mlHmAeRXNLBLBSdoXz7k=";
        };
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
