_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        ...
      }:
      lib.mkIf osConfig.features.fish.enable {
        programs.fish = {
          enable = true;
          interactiveShellInit = ''
            set fish_greeting
          '';
        };
      };

    nixos.default =
      {
        config,
        lib,
        pkgs,
        ...
      }:
      {
        config = lib.mkIf config.features.fish.enable {
          preservation.preserveAt."/persist".users = config.features.preservation.perUser (
            { relativePath, user, ... }:
            {
              directories = [
                "${relativePath user.xdg.dataHome}/fish"
              ];
            }
          );

          programs.fish.enable = true;

          users.defaultUserShell = lib.mkDefault pkgs.fish;
        };

        options.features.fish.enable = lib.mkOption {
          default = false;
          description = "Enable fish (friendly interactive shell).";
          type = lib.types.bool;
        };
      };
  };
}
