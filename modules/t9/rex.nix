# Rex (https://pkgs.superlogical.com/rex). Only imported by hosts that want it.
# Its SSH fallback is added to programs.ssh, which the `ssh-client` module enables.
{ inputs, ... }:
{
  flake.modules.homeManager.rex = {
    imports = [ inputs.rex.homeManagerModules.default ];

    programs.rex.enable = true;
    services.rex.enable = true;
  };
}
