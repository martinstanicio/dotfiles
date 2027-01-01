_: {
  flake.modules = {
    homeManager.default =
      {
        config,
        lib,
        osConfig,
        ...
      }:
      lib.mkIf osConfig.features.gaming.steam.enable {
        programs.noctalia.settings.theme.templates.community_ids = [ "steam" ];

        systemd.user.tmpfiles.rules = lib.mkIf osConfig.features.noctalia.shell.enable [
          "d ${config.xdg.dataHome}/Steam 0755 - - -"
          "d ${config.home.homeDirectory}/.steam 0755 - - -"
          "L ${config.home.homeDirectory}/.steam/steam - - - - ${config.xdg.dataHome}/Steam"
        ];
      };

    nixos.default =
      {
        config,
        lib,
        ...
      }:
      {
        config = lib.mkIf config.features.gaming.steam.enable {
          preservation.preserveAt."/persist".users = config.features.preservation.perUser (
            { relativePath, user, ... }:
            {
              directories = [
                ".steam"
                "${relativePath user.xdg.dataHome}/Steam"
                "Games/Steam"
              ];
            }
          );

          programs.steam.enable = true;
        };

        options.features.gaming.steam.enable = lib.mkOption {
          default = false;
          description = "Enable Steam (digital distribution platform and game launcher).";
          type = lib.types.bool;
        };
      };
  };
}
