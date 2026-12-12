# ~/.ssh/config, managed by home-manager. Other modules (e.g. rex) add their
# own entries to programs.ssh and rely on this being enabled.
{
  flake.modules.homeManager.ssh-client = {
    programs.ssh = {
      enable = true;
      # Set the defaults explicitly instead of relying on HM's deprecated ones.
      enableDefaultConfig = false;
      settings."*" = {
        # Don't forward your local ssh-agent to remote hosts (a compromised host could use your keys).
        ForwardAgent = false;
        # Don't automatically add keys to the agent when they're used.
        AddKeysToAgent = "no";
        # Don't compress traffic (only helps on slow links).
        Compression = false;
        # Don't send keepalive probes (0 = off).
        ServerAliveInterval = 0;
        # Disconnect after this many unanswered keepalives (only matters if the interval is set).
        ServerAliveCountMax = 3;
        # Store hostnames in known_hosts in plain text rather than hashed.
        HashKnownHosts = false;
        # Where trusted host keys are recorded.
        UserKnownHostsFile = "~/.ssh/known_hosts";
        # Don't share one connection between multiple ssh sessions to the same host.
        ControlMaster = "no";
        # Socket path used for connection sharing (unused while ControlMaster is off).
        ControlPath = "~/.ssh/master-%r@%n:%p";
        # Don't keep a shared connection alive in the background after the last session closes.
        ControlPersist = "no";
      };
    };
  };
}
