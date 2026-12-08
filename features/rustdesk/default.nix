_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        pkgs,
        ...
      }:
      lib.mkIf osConfig.features.rustdesk.enable {
        home.packages = with pkgs; [
          rustdesk-flutter
        ];
      };

    nixos.default =
      {
        config,
        lib,
        ...
      }:
      {
        config = lib.mkIf config.features.rustdesk.enable {
          preservation.preserveAt."/persist".users = config.features.preservation.perUser (
            { relativePath, user, ... }:
            {
              directories = [
                "${relativePath user.xdg.configHome}/rustdesk"
                "${relativePath user.xdg.dataHome}/rustdesk"
              ];
            }
          );
        };

        options.features.rustdesk.enable = lib.mkOption {
          default = false;
          description = "Enable RustDesk (remote desktop client).";
          type = lib.types.bool;
        };
      };
  };
}
