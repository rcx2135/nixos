{
  den.aspects.services.syncthing.nixos = {
    services.syncthing = {
      enable = true;
      user = "nophono";
      group = "users";
      dataDir = "/home/nophono";
      configDir = "/home/nophono/.config/syncthing";
      openDefaultPorts = true;
      overrideDevices = true;
      overrideFolders = true;

      settings = {
        devices.nobaldi-server = {
          id = "5NGJKHG-QFLLVZI-YVELJLT-N6KWBLC-2RMNDOU-7ZELG6V-7IZSNP5-GPICGAS";
          addresses = [
            "tcp://192.168.1.104:22000"
            "dynamic"
          ];
        };

        folders.navidrome-music = {
          id = "navidrome-music";
          label = "Music";
          path = "/home/nophono/media/music";
          devices = [ "nobaldi-server" ];
          type = "receiveonly";
        };
      };
    };
  };
}
