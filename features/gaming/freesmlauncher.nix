{ inputs, ... }: {
  flake-file.inputs.freesmlauncher = {
    inputs.nixpkgs.follows = "nixpkgs";
    url = "github:freesmteam/freesmlauncher";
  };

  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        pkgs,
        ...
      }:
      lib.mkIf osConfig.features.gaming.freesmlauncher.enable {
        home.packages = [
          inputs.freesmlauncher.packages.${pkgs.stdenv.hostPlatform.system}.default
        ];

        programs.noctalia.settings.theme.templates.community_ids = [ "prismlauncher" ];
      };

    nixos.default =
      {
        config,
        lib,
        ...
      }:
      {
        config = lib.mkIf config.features.gaming.freesmlauncher.enable {
          preservation.preserveAt."/persist".users = config.features.preservation.perUser (
            { relativePath, user, ... }:
            {
              directories = [
                "${relativePath user.xdg.dataHome}/FreesmLauncher"
              ];
            }
          );
        };

        options.features.gaming.freesmlauncher.enable = lib.mkOption {
          default = false;
          description = "Enable FreesmLauncher (Prism Launcher fork for Minecraft).";
          type = lib.types.bool;
        };
      };
  };
}
