{ inputs, ... }:
{
  flake-file.inputs.stylix = {
    url = "github:nix-community/stylix";
    inputs.nixpkgs.follows = "nixpkgs";
  };

  den.aspects.system.desktop.themes.stylix.nixos.imports = [
    inputs.stylix.nixosModules.stylix
  ];
}
