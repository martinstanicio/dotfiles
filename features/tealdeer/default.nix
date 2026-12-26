_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        ...
      }:
      lib.mkIf osConfig.features.tealdeer.enable {
        programs = {
          tealdeer = {
            enable = true;
            enableAutoUpdates = true;
            settings.updates.auto_update = true;
          };
          television.builtinChannels = [ "tldr" ];
        };
      };

    nixos.default =
      {
        config,
        lib,
        ...
      }:
      {
        config = lib.mkIf config.features.tealdeer.enable {
          preservation.preserveAt."/persist".users = config.features.preservation.perUser (
            { relativePath, user, ... }:
            {
              directories = [
                "${relativePath user.xdg.cacheHome}/tealdeer"
              ];
            }
          );
        };

        options.features.tealdeer.enable = lib.mkOption {
          default = false;
          description = "Enable tealdeer (fast tldr client written in Rust).";
          type = lib.types.bool;
        };
      };
  };
}
