_: {
  features.shell.available = [ "fish" ];

  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        ...
      }:
      lib.mkIf osConfig.features.shell.fish.enable {
        programs = {
          fish = {
            enable = true;
            interactiveShellInit = ''
              set fish_greeting
            '';
          };
          television.builtinChannels = [ "fish-history" ];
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
        config = lib.mkMerge [
          (lib.mkIf (config.features.shell.default == "fish") {
            features.shell = {
              fish.enable = lib.mkDefault true;
              resolved.package = pkgs.fish;
            };
          })

          (lib.mkIf config.features.shell.fish.enable {
            preservation.preserveAt."/persist".users = config.features.preservation.perUser (
              { relativePath, user, ... }:
              {
                directories = [
                  "${relativePath user.xdg.dataHome}/fish"
                ];
              }
            );

            programs.fish.enable = true;
          })
        ];

        options.features.shell.fish.enable = lib.mkOption {
          default = false;
          description = "Enable fish (friendly interactive shell).";
          type = lib.types.bool;
        };
      };
  };
}
