_: {
  flake.modules.nixos.default =
    {
      config,
      lib,
      ...
    }:
    {
      config = lib.mkIf config.features.sshd.enable {
        services.openssh = {
          enable = true;
          hostKeys = [
            {
              path = config.features.sshd.hostKey;
              type = "ed25519";
            }
          ];
          openFirewall = lib.mkDefault (!config.features.tailscale.enable);
          settings = {
            KbdInteractiveAuthentication = false;
            PasswordAuthentication = false;
          };
        };
      };

      options.features.sshd = {
        enable = lib.mkOption {
          default = false;
          description = "Enable OpenSSH server.";
          type = lib.types.bool;
        };

        hostKey = lib.mkOption {
          default = "/etc/ssh/ssh_host_ed25519_key";
          description = "Path to the SSH host private key.";
          type = lib.types.str;
        };
      };
    };
}
