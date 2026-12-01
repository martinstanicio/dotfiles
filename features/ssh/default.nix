{ ... }: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        ...
      }:
      lib.mkIf osConfig.features.ssh.enable {
        programs.ssh = {
          enable = true;
          enableDefaultConfig = false;
          settings."*" = {
            AddKeysToAgent = "yes";
            Compression = false;
            ControlMaster = "no";
            ControlPath = osConfig.features.ssh.controlPath;
            ControlPersist = "no";
            ForwardAgent = false;
            HashKnownHosts = false;
            ServerAliveCountMax = 3;
            ServerAliveInterval = 0;
            UserKnownHostsFile = osConfig.features.ssh.userKnownHostsFile;
          };
        };
      };

    nixos.default =
      {
        config,
        lib,
        ...
      }:
      let
        normalUsers = builtins.attrNames (lib.filterAttrs (_: user: user.isNormalUser) config.users.users);
      in
      {
        config = lib.mkIf config.features.ssh.enable {
          preservation.preserveAt."/persist".users = lib.genAttrs normalUsers (_: {
            directories = [
              {
                directory = ".ssh";
                mode = "0700";
              }
            ];
          });
        };

        options.features.ssh = {
          controlPath = lib.mkOption {
            default = "~/.ssh/master-%r@%n:%p";
            description = "Path to the control socket used for SSH connection sharing.";
            type = lib.types.str;
          };

          enable = lib.mkOption {
            default = false;
            description = "Enable OpenSSH client configuration.";
            type = lib.types.bool;
          };

          userKnownHostsFile = lib.mkOption {
            default = "~/.ssh/known_hosts";
            description = "Path to the user known_hosts file.";
            type = lib.types.str;
          };
        };
      };
  };
}
