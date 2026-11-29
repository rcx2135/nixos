{ inputs, den, ... }:
{
  flake-file.inputs.binary-ninja.url = "github:jchv/nix-binary-ninja";
  den.aspects.software.re = {
    includes = [
      (den.batteries.unfree [
        "binaryninja_linux_stable_personal_fixed.zip"
      ])
    ];

    nixos.nixpkgs.overlays = [ inputs.binary-ninja.overlays.default ];

    homeManager =
      { pkgs, ... }:
      {
        home.packages = [
          (
            (pkgs.binary-ninja-personal.override {
              overrideSource = pkgs.requireFile {
                name = "binaryninja_linux_stable_personal_fixed.zip";
                message = "add the archive with: nix-store --add-fixed sha256 /path/to/binaryninja_linux_stable_personal_fixed.zip";
                sha256 = "sha256-MEA7wlePo85mo3ddbVn5w91VnkPXOpNhce3CNezgEbo=";
              };
            }).overrideAttrs
              (old: {
                preInstall = (old.preInstall or "") + ''
                  rm -rf python3/PySide6/Qt/plugins
                '';
              })
          )
        ];
      };
  };
}
