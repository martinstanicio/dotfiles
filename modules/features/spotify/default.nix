_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        pkgs,
        ...
      }:
      lib.mkIf osConfig.features.spotify.enable {
        home.packages = with pkgs; [
          spotify
        ];

        programs.umbriel.settings.window_rule = [
          {
            default_maximize_to_edges = true;
            match.app_id = "^Spotify$";
          }
        ];
      };

    nixos.default =
      {
        config,
        lib,
        ...
      }:
      {
        config = lib.mkIf config.features.spotify.enable {
          preservation.preserveAt."/persist".users = config.features.preservation.perUser (
            { relativePath, user, ... }:
            {
              directories = [
                "${relativePath user.xdg.cacheHome}/spotify"
                "${relativePath user.xdg.configHome}/spotify"
              ];
            }
          );
        };

        options.features.spotify.enable = lib.mkOption {
          default = false;
          description = "Enable Spotify (music streaming client).";
          type = lib.types.bool;
        };
      };
  };
}
