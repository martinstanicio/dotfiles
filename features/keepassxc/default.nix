_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        ...
      }:
      lib.mkIf osConfig.features.keepassxc.enable {
        programs = {
          keepassxc.enable = true;
          umbriel.settings.window_rule = [
            {
              block_capture = true;
              match.app_id = "^org\\.keepassxc\\.KeePassXC$";
            }
          ];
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
        config = lib.mkIf config.features.keepassxc.enable {
          preservation.preserveAt."/persist".users = lib.genAttrs normalUsers (_: {
            directories = [
              ".config/keepassxc"
              ".local/state/keepassxc"
            ];
          });
        };

        options.features.keepassxc.enable = lib.mkOption {
          default = false;
          description = "Enable KeePassXC (cross-platform password manager).";
          type = lib.types.bool;
        };
      };
  };
}
