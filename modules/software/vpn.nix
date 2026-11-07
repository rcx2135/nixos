{
  den.aspects.software.vpn.nixos =
    { ... }:
    {
      services.mullvad-vpn.enable = true;
      services.mullvad-vpn.gui.enable = true;

    };
}
