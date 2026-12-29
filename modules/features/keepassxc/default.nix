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
      {
        config = lib.mkIf config.features.keepassxc.enable {
          preservation.preserveAt."/persist".users = config.features.preservation.perUser (
            { relativePath, user, ... }:
            {
              directories = [
                "${relativePath user.xdg.configHome}/keepassxc"
                "${relativePath user.xdg.stateHome}/keepassxc"
              ];
            }
          );
        };

        options.features.keepassxc.enable = lib.mkOption {
          default = false;
          description = "Enable KeePassXC (cross-platform password manager).";
          type = lib.types.bool;
        };
      };
  };
}
