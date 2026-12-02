{ ... }:
{
  networking = {
    hostName = "marklab";
    domain = "local";

    networkmanager = {
      enable = true;
      dns = "systemd-resolved";
    };
  };

  services.resolved = {
    enable = true;
    settings.Resolve = {
      DNSSEC = "allow-downgrade";
      FallbackDNS = [ "77.88.8.8" "77.88.8.1" "8.8.8.8" "8.8.4.4" ];
    };
  };
}
