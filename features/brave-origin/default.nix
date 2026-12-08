_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        pkgs,
        ...
      }:
      lib.mkIf osConfig.features.brave-origin.enable {
        home.packages =
          with pkgs;
          [
            brave-origin
          ]
          ++ lib.optional osConfig.features.noctalia.shell.enable (python3.withPackages (ps: [ ps.pillow ]));

        programs.noctalia.settings.theme.templates.community_ids = [ "brave-origin" ];
      };

    nixos.default =
      {
        config,
        lib,
        ...
      }:
      {
        config = lib.mkIf config.features.brave-origin.enable {
          features.gnome-keyring.enable = lib.mkDefault true;

          preservation.preserveAt."/persist".users = config.features.preservation.perUser (
            { relativePath, user, ... }:
            {
              directories = [
                "${relativePath user.xdg.configHome}/BraveSoftware"
              ];
            }
          );
        };

        options.features.brave-origin.enable = lib.mkOption {
          default = false;
          description = "Enable Brave Origin web browser.";
          type = lib.types.bool;
        };
      };
  };
}
