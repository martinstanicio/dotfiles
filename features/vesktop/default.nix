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
      let
        normalUsers = builtins.attrNames (lib.filterAttrs (_: user: user.isNormalUser) config.users.users);
      in
      {
        config = lib.mkIf config.features.vesktop.enable {
          features.gnome-keyring.enable = lib.mkDefault true;

          preservation.preserveAt."/persist".users = lib.genAttrs normalUsers (_: {
            directories = [
              ".config/vesktop"
            ];
          });
        };

        options.features.vesktop.enable = lib.mkOption {
          default = false;
          description = "Enable Vesktop (custom Discord desktop client with Vencord).";
          type = lib.types.bool;
        };
      };
  };
}
