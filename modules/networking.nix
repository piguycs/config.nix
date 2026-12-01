{ config, ... } :
{
  services.tailscale = {
    enable = true;
    openFirewall = true;
  };

  networking = {
    networkmanager.enable = true;

    nftables.enable = true;

    firewall = {
      enable = true;

      trustedInterfaces = [ config.services.tailscale.interfaceName ];
    };
  };

  systemd.services.tailscaled.environment.TS_DEBUG_FIREWALL_MODE = "nftables";

  services.resolved = {
    enable = true;
  };
}
