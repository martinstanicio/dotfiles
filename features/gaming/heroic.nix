_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        pkgs,
        ...
      }:
      lib.mkIf osConfig.features.gaming.heroic.enable {
        home.packages = with pkgs; [
          heroic
        ];

        programs.noctalia.settings.theme.templates.community_ids = [ "heroiclauncher" ];
      };

    nixos.default =
      {
        config,
        lib,
        ...
      }:
      {
        config = lib.mkIf config.features.gaming.heroic.enable {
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
        };

        options.features.gaming.heroic.enable = lib.mkOption {
          default = false;
          description = "Enable Heroic Games Launcher (GOG, Epic, and Amazon Games launcher).";
          type = lib.types.bool;
        };
      };
  };
}
