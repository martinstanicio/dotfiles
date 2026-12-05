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
      let
        normalUsers = builtins.attrNames (lib.filterAttrs (_: user: user.isNormalUser) config.users.users);
      in
      {
        config = lib.mkIf config.features.spotify.enable {
          preservation.preserveAt."/persist".users = lib.genAttrs normalUsers (_: {
            directories = [
              ".cache/spotify"
              ".config/spotify"
            ];
          });
        };

        options.features.spotify.enable = lib.mkOption {
          default = false;
          description = "Enable Spotify (music streaming client).";
          type = lib.types.bool;
        };
      };
  };
}
