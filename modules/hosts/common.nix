{ lib, pkgs, ... }:
{

  den.schema.host = {

    owner = "nophono";
    users.nophono = {
      isNormalUser = true;
      description = "nophono";
      classes = [ "homeManager" ];
    };
  };

  den.homes.x86_64-linux.nophono = { };

  den.schema.user.classes = lib.mkDefault [ "homeManager" ];
}
