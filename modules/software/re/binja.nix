{ inputs, den, ... }:
{
  flake-file.inputs.binary-ninja.url = "github:jchv/nix-binary-ninja";
  den.aspects.software.re = {
    includes = [
      (den.batteries.unfree [
        "binaryninja_linux_stable_personal_fixed.zip"
      ])
    ];
    homeManager =
      { pkgs, ... }:
      {
        imports = [ inputs.binary-ninja.hmModules.binaryninja ];

        programs.binary-ninja = {
          enable = true;
          package =
            (pkgs.binary-ninja-personal.override {
              overrideSource = pkgs.requireFile {
                name = "binaryninja_linux_stable_personal_fixed.zip";
                message = "add the archive with: nix-store --add-fixed sha256 /path/to/binaryninja_linux_stable_personal_fixed.zip";
                sha256 = "sha256-MEA7wlePo85mo3ddbVn5w91VnkPXOpNhce3CNezgEbo="; # nix-store --add-fixed sha256 /location/binaryninja_linux_stable_personal_fixed.zip
              };
            }).overrideAttrs
              (old: {

                preInstall = (old.preInstall or "") + ''
                  rm -rf python3/PySide6/Qt/plugins
                '';
              });
        };
      };
  };
}
