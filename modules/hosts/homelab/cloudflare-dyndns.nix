{
  configurations.nixos.homelab.module =
    { ... }:
    {
      services.cloudflare-dyndns = {
        enable = false;
        apiTokenFile = "/keep/cloudflare-keys/api-key";
        ipv6 = true;
        ipv4 = false;
        deleteMissing = true;
        domains = [ "srv.carschandler.com" ];
      };
    };
}
