{

  den.aspects.system.fido2 = {
    nixos =
      { pkgs, ... }:
      {
        environment.systemPackages = [
          pkgs.libfido2
          pkgs.fido2-manage
          pkgs.age-plugin-fido2-hmac
        ];

        services.udev.extraRules = ''
          # this udev file should be used with udev 188 and newer
          ACTION!="add|change", GOTO="u2f_end"

          # PID for FIDO U2F
          KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="349e", ATTRS{idProduct}=="0024", TAG+="uaccess"

          LABEL="u2f_end"
        '';
      };

  };
}
