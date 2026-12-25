{
  config,
  lib,
  ...
}:
let
  flakeConfig = config;
in
{
  config.flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        ...
      }:
      let
        inherit (osConfig.features.browser.resolved) command desktopFile;
      in
      {
        home.sessionVariables = lib.optionalAttrs (command != null) {
          BROWSER = command;
        };

        xdg.mimeApps = lib.mkIf (desktopFile != null) {
          defaultApplications = {
            "application/xhtml+xml" = [ desktopFile ];
            "text/html" = [ desktopFile ];
            "x-scheme-handler/about" = [ desktopFile ];
            "x-scheme-handler/http" = [ desktopFile ];
            "x-scheme-handler/https" = [ desktopFile ];
            "x-scheme-handler/unknown" = [ desktopFile ];
          };
          enable = true;
        };
      };

    nixos.default =
      {
        config,
        lib,
        ...
      }:
      let
        selected = config.features.browser.default;
      in
      {
        config = {
          assertions = [
            {
              assertion = selected == null || config.features.browser.${selected}.enable;
              message = "features.browser.default is set to \"${toString selected}\", but features.browser.${toString selected}.enable is false.";
            }
          ];
        };

        options.features.browser = {
          default = lib.mkOption {
            default = null;
            description = "Default web browser.";
            type = lib.types.nullOr (lib.types.enum flakeConfig.features.browser.available);
          };

          resolved = {
            chromiumProfileDir = lib.mkOption {
              default = null;
              internal = true;
              type = lib.types.nullOr lib.types.str;
            };

            command = lib.mkOption {
              default = null;
              internal = true;
              type = lib.types.nullOr lib.types.str;
            };

            desktopFile = lib.mkOption {
              default = null;
              internal = true;
              type = lib.types.nullOr lib.types.str;
            };

            package = lib.mkOption {
              default = null;
              internal = true;
              type = lib.types.nullOr lib.types.package;
            };
          };
        };
      };
  };

  options.features.browser.available = lib.mkOption {
    default = [ ];
    description = "Registered web browser identifiers.";
    type = lib.types.listOf lib.types.str;
  };
}
