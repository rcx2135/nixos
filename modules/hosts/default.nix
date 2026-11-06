{ den, ... }:
{
  den.default = {
    includes = with den.aspects; [

      system.locale

    ];

    nixos = {
      home-manager = {
        # useGlobalPkgs = true;
        useUserPackages = true;
        backupFileExtension = "hm-backup";
      };

      system = {
        stateVersion = "26.05";
      };

      nix = {
        optimise.automatic = true;

        gc = {
          automatic = true;
          dates = "weekly";
          options = "--delete-older-than 14d";
        };

        settings.experimental-features = [
          "nix-command"
          "flakes"
        ];
      };
    };

    homeManager = {
      home.stateVersion = "26.05";
    };
  };
}
