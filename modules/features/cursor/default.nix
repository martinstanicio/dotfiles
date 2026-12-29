_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        ...
      }:
      lib.mkIf osConfig.features.cursor.enable {
        home.pointerCursor = {
          enable = true;
          gtk.enable = true;
          inherit (osConfig.features.cursor) name package size;
          sway.enable = osConfig.features.sway.enable;
          x11.enable = true;
        };

        programs.umbriel.settings.input.cursor = lib.mkIf osConfig.features.noctalia.umbriel.enable {
          inherit (osConfig.features.cursor) size;
          theme = osConfig.features.cursor.name;
        };
      };

    nixos.default =
      {
        config,
        lib,
        pkgs,
        ...
      }:
      {
        config = lib.mkIf config.features.cursor.enable {
          services.displayManager.noctalia-greeter.settings.cursor =
            lib.mkIf config.features.noctalia.greeter.enable
              {
                inherit (config.features.cursor) size;
                path = config.features.cursor.package;
                theme = config.features.cursor.name;
              };
        };

        options.features.cursor = {
          enable = lib.mkOption {
            default = false;
            description = "Enable custom cursor theme.";
            type = lib.types.bool;
          };

          name = lib.mkOption {
            default = "Bibata-Modern-Ice";
            description = "Exact, case-sensitive cursor theme directory name under share/icons.";
            type = lib.types.str;
          };

          package = lib.mkOption {
            default = pkgs.bibata-cursors;
            description = "Package providing the cursor theme.";
            type = lib.types.package;
          };

          size = lib.mkOption {
            default = 24;
            description = "Cursor size in logical pixels.";
            type = lib.types.int;
          };
        };
      };
  };
}
