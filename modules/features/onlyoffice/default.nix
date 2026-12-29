_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        ...
      }:
      lib.mkIf osConfig.features.onlyoffice.enable {
        programs.onlyoffice = {
          enable = true;
          settings = {
            editorWindowMode = true;
            titlebar = "custom";
            UITheme = "theme-contrast-dark";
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
        config = lib.mkIf config.features.onlyoffice.enable {
          preservation.preserveAt."/persist".users = config.features.preservation.perUser (
            { relativePath, user, ... }:
            {
              directories = [
                "${relativePath user.xdg.configHome}/onlyoffice"
                "${relativePath user.xdg.dataHome}/onlyoffice"
              ];
            }
          );
        };

        options.features.onlyoffice.enable = lib.mkOption {
          default = false;
          description = "Enable ONLYOFFICE Desktop Editors (office suite).";
          type = lib.types.bool;
        };
      };
  };
}
