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
      let
        normalUsers = builtins.attrNames (lib.filterAttrs (_: user: user.isNormalUser) config.users.users);
      in
      {
        config = lib.mkIf config.features.onlyoffice.enable {
          preservation.preserveAt."/persist".users = lib.genAttrs normalUsers (_: {
            directories = [
              ".config/onlyoffice"
              ".local/share/onlyoffice"
            ];
          });
        };

        options.features.onlyoffice.enable = lib.mkOption {
          default = false;
          description = "Enable ONLYOFFICE Desktop Editors (office suite).";
          type = lib.types.bool;
        };
      };
  };
}
