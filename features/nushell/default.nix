_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        ...
      }:
      lib.mkIf osConfig.features.nushell.enable {
        programs.nushell = {
          enable = true;
          settings.show_banner = false;
        };
      };

    nixos.default =
      {
        config,
        lib,
        ...
      }:
      {
        config = lib.mkIf config.features.nushell.enable {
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
        };

        options.features.nushell.enable = lib.mkOption {
          default = false;
          description = "Enable Nushell (a new type of shell).";
          type = lib.types.bool;
        };
      };
  };
}
