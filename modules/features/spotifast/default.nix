_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        pkgs,
        ...
      }:
      lib.mkIf osConfig.features.spotifast.enable {
        home.packages = with pkgs; [
          spotifast
        ];

        programs = {
          noctalia.settings.theme.templates.community_ids = [ "spotifast" ];
          umbriel.settings.window_rule = [
            {
              default_maximize_to_edges = true;
              match.app_id = "^Spotifast$";
            }
          ];
        };
      };

    nixos.default =
      {
        config,
        lib,
        ...
      }:
      let
        nice = -19;
        rtprio = 95;
      in
      {
        config = lib.mkIf config.features.spotifast.enable {
          features.gnome-keyring.enable = lib.mkDefault true;

          preservation.preserveAt."/persist".users = config.features.preservation.perUser (
            { relativePath, user, ... }:
            {
              directories = [
                "${relativePath user.xdg.cacheHome}/spotifast"
                "${relativePath user.xdg.configHome}/spotifast"
                "${relativePath user.xdg.stateHome}/spotifast"
              ];
            }
          );

          security.pam.loginLimits = [
            {
              domain = "@users";
              item = "nice";
              type = "-";
              value = nice;
            }
            {
              domain = "@users";
              item = "rtprio";
              type = "-";
              value = rtprio;
            }
          ];

          systemd.user.settings.Manager = {
            DefaultLimitNICE = lib.mkDefault nice;
            DefaultLimitRTPRIO = lib.mkDefault rtprio;
          };
        };

        options.features.spotifast.enable = lib.mkOption {
          default = false;
          description = "Enable Spotifast (fast native Spotify client).";
          type = lib.types.bool;
        };
      };
  };
}
