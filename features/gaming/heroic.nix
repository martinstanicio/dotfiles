_: {
  flake.modules = {
    homeManager.default =
      {
        config,
        lib,
        osConfig,
        pkgs,
        ...
      }:
      lib.mkIf osConfig.features.gaming.heroic.enable {
        home.packages = [
          (pkgs.heroic.override {
            extraLibraries =
              pkgs:
              lib.optional osConfig.programs.gamemode.enable pkgs.gamemode.lib
              ++ lib.optional config.programs.mangohud.enable pkgs.mangohud;
            extraPkgs =
              pkgs:
              lib.optional osConfig.programs.gamemode.enable pkgs.gamemode
              ++ lib.optional osConfig.programs.gamescope.enable pkgs.gamescope
              ++ lib.optional config.programs.mangohud.enable pkgs.mangohud;
          })
        ];

        programs = {
          mangohud.enable = true;
          noctalia.settings.theme.templates.community_ids = [ "heroiclauncher" ];
        };
      };

    nixos.default =
      {
        config,
        lib,
        ...
      }:
      {
        config = lib.mkIf config.features.gaming.heroic.enable {
          features.gnome-keyring.enable = lib.mkDefault true;

          hardware.graphics.enable32Bit = true;

          preservation.preserveAt."/persist".users = config.features.preservation.perUser (
            { relativePath, user, ... }:
            {
              directories = [
                "${relativePath user.xdg.configHome}/heroic"
                "${relativePath user.xdg.configHome}/legendary"
                "Games/Heroic"
              ];
            }
          );

          programs = {
            gamemode.enable = true;
            gamescope.enable = true;
          };

          users.groups.gamemode.members = lib.mkIf config.programs.gamemode.enable config.users.enabledUsers;
        };

        options.features.gaming.heroic.enable = lib.mkOption {
          default = false;
          description = "Enable Heroic Games Launcher (GOG, Epic, and Amazon Games launcher).";
          type = lib.types.bool;
        };
      };
  };
}
