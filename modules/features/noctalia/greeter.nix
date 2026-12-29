_: {
  flake-file.inputs.noctalia-greeter = {
    inputs.nixpkgs.follows = "nixpkgs";
    url = "github:noctalia-dev/noctalia-greeter";
  };

  flake.modules.nixos.default =
    {
      config,
      inputs,
      lib,
      ...
    }:
    {
      imports = [
        inputs.noctalia-greeter.nixosModules.default
      ];

      config = lib.mkIf config.features.noctalia.greeter.enable {
        preservation.preserveAt."/persist".directories = [
          {
            directory = "/var/lib/noctalia-greeter";
            group = "greeter";
            mode = "0750";
            user = "greeter";
          }
        ];

        security.pam.services.greetd.enableGnomeKeyring = config.features.gnome-keyring.enable;

        services.displayManager.noctalia-greeter = {
          enable = true;
          passwordless-sync-users = lib.mkDefault config.users.enabledUsers;
          settings = {
            appearance = {
              hide_logo = true;
              scheme = "Synced";
              scheme_selector_position = "hidden";
            };
            session.default = lib.mkDefault "Umbriel";
            user.default = lib.mkIf (config.features.noctalia.greeter.defaultUser != null) (
              lib.mkDefault config.features.noctalia.greeter.defaultUser
            );
          };
        };
      };

      options.features.noctalia.greeter = {
        defaultUser = lib.mkOption {
          default = null;
          description = "Default user for Noctalia Greeter.";
          type = lib.types.nullOr (lib.types.enum config.users.enabledUsers);
        };

        enable = lib.mkOption {
          default = false;
          description = "Enable Noctalia Greeter (minimal login greeter for greetd).";
          type = lib.types.bool;
        };
      };
    };
}
