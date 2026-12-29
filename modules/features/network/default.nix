_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        ...
      }:
      lib.mkIf osConfig.features.network.enable {
        programs.television.builtinChannels = [ "wifi" ];
      };

    nixos.default =
      {
        config,
        lib,
        ...
      }:
      {
        config = lib.mkIf config.features.network.enable {
          features.gnome-keyring.enable = lib.mkDefault true;

          networking.networkmanager = {
            enable = true;
            wifi.powersave = true;
          };

          preservation.preserveAt."/persist".directories = [
            "/etc/NetworkManager/system-connections"
          ];

          users.groups.networkmanager.members = config.users.enabledUsers;
        };

        options.features.network.enable = lib.mkOption {
          default = false;
          description = "Enable NetworkManager networking.";
          type = lib.types.bool;
        };
      };
  };
}
