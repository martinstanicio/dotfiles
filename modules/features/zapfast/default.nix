_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        pkgs,
        ...
      }:
      lib.mkIf osConfig.features.zapfast.enable {
        home.packages = with pkgs; [
          zapfast
        ];

        programs.noctalia.settings.theme.templates.community_ids = [ "zapfast" ];
      };

    nixos.default =
      {
        config,
        lib,
        ...
      }:
      {
        config = lib.mkIf config.features.zapfast.enable {
          features.gnome-keyring.enable = lib.mkDefault true;

          preservation.preserveAt."/persist".users = config.features.preservation.perUser (
            { relativePath, user, ... }:
            {
              directories = [
                "${relativePath user.xdg.cacheHome}/zapfast"
                "${relativePath user.xdg.configHome}/zapfast"
                "${relativePath user.xdg.stateHome}/zapfast"
              ];
            }
          );
        };

        options.features.zapfast.enable = lib.mkOption {
          default = false;
          description = "Enable ZapFast (fast native WhatsApp client).";
          type = lib.types.bool;
        };
      };
  };
}
