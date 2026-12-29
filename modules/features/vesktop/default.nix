_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        ...
      }:
      lib.mkIf osConfig.features.vesktop.enable {
        programs = {
          noctalia.settings.theme.templates.community_ids = [ "discord" ];
          vesktop = {
            enable = true;
            settings = {
              arRPC = true;
              clickTrayToShowHide = true;
              disableMinSize = true;
              discordBranch = "stable";
              minimizeToTray = true;
            };
            vencord.settings.enabledThemes = lib.mkIf osConfig.features.noctalia.shell.enable [
              "discord-system24.css"
            ];
          };
        };
      };

    nixos.default =
      {
        config,
        lib,
        ...
      }:
      {
        config = lib.mkIf config.features.vesktop.enable {
          features.gnome-keyring.enable = lib.mkDefault true;

          preservation.preserveAt."/persist".users = config.features.preservation.perUser (
            { relativePath, user, ... }:
            {
              directories = [
                "${relativePath user.xdg.configHome}/vesktop"
              ];
            }
          );
        };

        options.features.vesktop.enable = lib.mkOption {
          default = false;
          description = "Enable Vesktop (custom Discord desktop client with Vencord).";
          type = lib.types.bool;
        };
      };
  };
}
