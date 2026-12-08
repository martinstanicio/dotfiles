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
      let
        normalUsers = builtins.attrNames (lib.filterAttrs (_: user: user.isNormalUser) config.users.users);
      in
      {
        config = lib.mkIf config.features.gaming.steam.enable {
          preservation.preserveAt."/persist".users = lib.genAttrs normalUsers (_: {
            directories = [
              ".local/share/Steam"
              ".steam"
            ];
          });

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
