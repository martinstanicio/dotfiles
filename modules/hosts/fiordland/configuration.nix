_: {
  flake.modules.nixos.fiordland =
    { config, ... }:
    {
      environment.etc."ssh/ssh_host_ed25519_key.pub".source = ./ssh_host_ed25519_key.pub;

      features = {
        browser.default = "brave-origin";
        clipboard.enable = true;
        cursor.enable = true;
        fonts.enable = true;
        keepassxc.enable = true;
        network.enable = true;
        noctalia = {
          enable = true;
          shell = {
            battery-threshold.enable = false;
            displays."0x024B" = {
              height = 768.0;
              width = 1366.0;
            };
          };
        };
        sshd.enable = true;
        tailscale.enable = true;
        terminal.default = "kitty";
      };

      home-manager.sharedModules = [
        {
          programs = {
            noctalia.settings = {
              backdrop.enabled = false;
              shell = {
                animation.enabled = false;
                corner_radius_scale = 0.0;
              };
            };

            umbriel.settings = {
              animation.enabled = false;
              appearance = {
                blur = {
                  client_requests = false;
                  enabled = false;
                };
                corner_radius = 0;
              };
              overview.background_blur = false;
            };
          };
        }
      ];

      services.earlyoom = {
        enable = true;
        enableNotifications = true;
      };

      sops.secrets.ssh-host-ed25519-key = {
        key = "ssh-private-key";
        mode = "0600";
        path = config.features.sshd.hostKey;
        sopsFile = ./secrets.yaml;
      };
    };
}
