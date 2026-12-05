{
  configurations.nixos.homelab.module =
    { ... }:
    {
      services.netbird.clients.default = {
        login = {
          enable = true;
          setupKeyFile = "/keep/keys/netbird-setup.key";
        };

        port = 51820;
        ui.enable = false;

        # Declarative equivalent of `netbird up --management-url`. The module
        # merges this into config.json, so keep the shape expected by Go's
        # url.URL JSON representation.
        config.ManagementURL = {
          Scheme = "https";
          Opaque = "";
          User = null;
          Host = "vpn.carschandler.com:443";
          Path = "";
          Fragment = "";
          RawQuery = "";
          RawPath = "";
          RawFragment = "";
          ForceQuery = false;
          OmitHost = false;
        };

        # Explicitly set false because the module's config merge overlays keys
        # but does not remove stale values from config.json. NetBird's embedded
        # SSH server intercepts tunnel port 22, and in hardened mode cannot
        # switch to a real login user, so ordinary sshd is used instead.
        config.ServerSSHAllowed = false;
        openFirewall = true;
        openInternalFirewall = true;
      };

      users.users.chan.extraGroups = [ "netbird-default" ];

      # Rootless Docker can bind Traefik directly to 80/443 via the sysctl in
      # the host module, so local access to vpn.carschandler.com needs no NAT.
    };
}
