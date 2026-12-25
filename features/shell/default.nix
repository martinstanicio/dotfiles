{
  config,
  lib,
  ...
}:
let
  flakeConfig = config;
in
{
  config.flake.modules.nixos.default =
    {
      config,
      lib,
      ...
    }:
    let
      selected = config.features.shell.default;
      inherit (config.features.shell.resolved) package;
    in
    {
      config = {
        assertions = [
          {
            assertion = selected == null || config.features.shell.${selected}.enable;
            message = "features.shell.default is set to \"${toString selected}\", but features.shell.${toString selected}.enable is false.";
          }
        ];

        users.defaultUserShell = lib.mkIf (package != null) package;
      };

      options.features.shell = {
        default = lib.mkOption {
          default = null;
          description = "Default user shell.";
          type = lib.types.nullOr (lib.types.enum flakeConfig.features.shell.available);
        };

        resolved.package = lib.mkOption {
          default = null;
          internal = true;
          type = lib.types.nullOr lib.types.package;
        };
      };
    };

  options.features.shell.available = lib.mkOption {
    default = [ ];
    description = "Registered shell identifiers.";
    type = lib.types.listOf lib.types.str;
  };
}
