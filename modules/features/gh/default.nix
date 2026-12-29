_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        ...
      }:
      lib.mkIf osConfig.features.gh.enable {
        programs = {
          gh = {
            enable = true;
            settings.git_protocol = if osConfig.features.ssh.enable then "ssh" else "https";
          };

          television.builtinChannels = [
            "gh-issues"
            "gh-prs"
          ];
        };
      };

    nixos.default =
      {
        config,
        lib,
        ...
      }:
      {
        config = lib.mkIf config.features.gh.enable {
          features.gnome-keyring.enable = lib.mkDefault true;

          preservation.preserveAt."/persist".users = config.features.preservation.perUser (
            { relativePath, user, ... }:
            {
              directories = [
                {
                  directory = "${relativePath user.xdg.configHome}/gh";
                  mode = "0700";
                }
                "${relativePath user.xdg.dataHome}/gh"
                "${relativePath user.xdg.stateHome}/gh"
              ];
            }
          );
        };

        options.features.gh.enable = lib.mkOption {
          default = false;
          description = "Enable GitHub CLI (gh).";
          type = lib.types.bool;
        };
      };
  };
}
