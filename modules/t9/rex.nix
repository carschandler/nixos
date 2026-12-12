# Rex (https://pkgs.superlogical.com/rex). Only imported by hosts that want it.
{ inputs, ... }:
{
  flake.modules.homeManager.rex = {
    imports = [ inputs.rex.homeManagerModules.default ];

    programs.rex.enable = true;
    services.rex.enable = true;

    # home-manager writes ~/.ssh/config only when this is on, and
    # programs.rex adds the SSH fallback to it.
    programs.ssh.enable = true;
  };
}
