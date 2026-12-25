_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        ...
      }:
      lib.mkIf osConfig.features.lazygit.enable {
        home.shellAliases.lg = "lazygit";
        programs = {
          lazygit = {
            enable = true;
            enableBashIntegration = osConfig.features.bash.enable;
            enableFishIntegration = osConfig.features.fish.enable;
            enableNushellIntegration = osConfig.features.nushell.enable;
            settings.update.method = "never";
          };
          noctalia.settings.theme.templates.community_ids = [ "lazygit" ];
        };
      };

    nixos.default =
      {
        config,
        lib,
        ...
      }:
      {
        config = lib.mkIf config.features.lazygit.enable {
          preservation.preserveAt."/persist".users = config.features.preservation.perUser (
            { relativePath, user, ... }:
            {
              directories = [
                "${relativePath user.xdg.stateHome}/lazygit"
              ];
            }
          );
        };

        options.features.lazygit.enable = lib.mkOption {
          default = false;
          description = "Enable lazygit (simple terminal UI for git commands).";
          type = lib.types.bool;
        };
      };
  };
}
