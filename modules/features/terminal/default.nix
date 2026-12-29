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
        inherit (osConfig.features.terminal.resolved) command;
      in
      lib.mkIf (command != null) {
        home.sessionVariables.TERMINAL = command;
      };

    nixos.default =
      {
        config,
        lib,
        ...
      }:
      let
        selected = config.features.terminal.default;
      in
      {
        config = {
          assertions = [
            {
              assertion = selected == null || config.features.terminal.${selected}.enable;
              message = "features.terminal.default is set to \"${toString selected}\", but features.terminal.${toString selected}.enable is false.";
            }
          ];
        };

        options.features.terminal = {
          default = lib.mkOption {
            default = null;
            description = "Default terminal emulator.";
            type = lib.types.nullOr (lib.types.enum flakeConfig.features.terminal.available);
          };

          resolved = {
            command = lib.mkOption {
              default = null;
              internal = true;
              type = lib.types.nullOr lib.types.str;
            };

            execPrefix = lib.mkOption {
              default = null;
              internal = true;
              type = lib.types.nullOr lib.types.str;
            };
          };
        };
      };
  };

  options.features.terminal.available = lib.mkOption {
    default = [ ];
    description = "Registered terminal emulator identifiers.";
    type = lib.types.listOf lib.types.str;
  };
}
