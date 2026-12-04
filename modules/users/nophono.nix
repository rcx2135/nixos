{ den, lib, ... }:
{
  den.aspects.nophono = {
    includes = [
      den.batteries.host-aspects
      den.provides.primary-user
      (den.provides.user-shell "fish")
    ];

    homeManager = {
      programs.home-manager.enable = true;
      home.homeDirectory = lib.mkDefault "/home/nophono";
      home.username = lib.mkDefault "nophono";
    };

    user.extraGroups = [
      "wheel"
      "docker"
         "libvirtd"
    ];
  };
}
