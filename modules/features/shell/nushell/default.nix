_: {
  features.shell.available = [ "nushell" ];

  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        ...
      }:
      lib.mkIf osConfig.features.shell.nushell.enable {
        programs = {
          nushell = {
            enable = true;
            settings.show_banner = false;
          };
          television.builtinChannels = [ "nu-history" ];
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
        config = lib.mkMerge [
          (lib.mkIf (config.features.shell.default == "nushell") {
            features.shell = {
              nushell.enable = lib.mkDefault true;
              resolved.package = pkgs.nushell;
            };
          })

          (lib.mkIf config.features.shell.nushell.enable {
            preservation.preserveAt."/persist".users = config.features.preservation.perUser (
              { relativePath, user, ... }:
              {
                directories = [
                  "${relativePath user.xdg.dataHome}/nushell"
                ];
                files = [
                  "${relativePath user.xdg.configHome}/nushell/history.txt"
                ];
              }
            );

            programs.nushell.enable = true;
          })
        ];

        options.features.shell.nushell.enable = lib.mkOption {
          default = false;
          description = "Enable Nushell (a new type of shell).";
          type = lib.types.bool;
        };
      };
  };
}
