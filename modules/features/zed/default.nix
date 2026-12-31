_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        ...
      }:
      lib.mkIf osConfig.features.zed.enable {
        programs = {
          noctalia.settings.theme.templates.community_ids = [ "zed" ];
          zed-editor.enable = true;
        };
      };

    nixos.default =
      {
        config,
        lib,
        ...
      }:
      {
        config = lib.mkIf config.features.zed.enable {
          preservation.preserveAt."/persist".users = config.features.preservation.perUser (
            { relativePath, user, ... }:
            {
              directories = [
                "${relativePath user.xdg.configHome}/zed"
                "${relativePath user.xdg.dataHome}/zed"
              ];
            }
          );
        };

        options.features.zed.enable = lib.mkOption {
          default = false;
          description = "Enable Zed editor.";
          type = lib.types.bool;
        };
      };
  };
}
