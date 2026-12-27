{ config, ... }:

{
  virtualisation.incus = {
    enable = true;
    ui.enable = true;
  };

  networking.nftables = {
    enable = true;
  };

  services.dnsmasq = {
    enable = true;
  };
}
