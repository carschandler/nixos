{ config, ... }:
{
  flake.modules.nixos.ssh-server =
    { lib, ... }:
    {
      services.openssh = {
        enable = true;
        settings = {
          PasswordAuthentication = false;
          KbdInteractiveAuthentication = false;
          PermitRootLogin = "prohibit-password"; # "yes", "without-password", "prohibit-password", "forced-commands-only", "no"
          AllowUsers = config.meta.users.admins;
          # TEMPORARY: non-ETM hmac-sha2-256 for a legacy client. Setting Macs replaces
          # the NixOS defaults, so they are repeated here. Remove the last entry when done.
          Macs = [
            "hmac-sha2-512-etm@openssh.com"
            "hmac-sha2-256-etm@openssh.com"
            "umac-128-etm@openssh.com"
            "hmac-sha2-256"
          ];
        };
      };

      users.users.${config.meta.users.main.username}.openssh.authorizedKeys.keyFiles =
        lib.filesystem.listFilesRecursive ./ssh-keys;
    };
}
