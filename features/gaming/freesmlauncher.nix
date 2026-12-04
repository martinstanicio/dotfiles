{ inputs, ... }: {
  flake-file.inputs.freesmlauncher = {
    inputs.nixpkgs.follows = "nixpkgs";
    url = "github:freesmteam/freesmlauncher";
  };

  flake.modules = {
    homeManager.default =
      {
        config,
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

        systemd.user.tmpfiles.rules = lib.mkIf osConfig.features.noctalia.shell.enable [
          "d ${config.xdg.dataHome}/FreesmLauncher/themes 0755 - - -"
        ];

        xdg.dataFile."PrismLauncher/themes" = lib.mkIf osConfig.features.noctalia.shell.enable {
          source = config.lib.file.mkOutOfStoreSymlink "${config.xdg.dataHome}/FreesmLauncher/themes";
        };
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
        config = lib.mkIf config.features.gaming.freesmlauncher.enable {
          preservation.preserveAt."/persist".users = lib.genAttrs normalUsers (_: {
            directories = [
              ".local/share/FreesmLauncher"
            ];
          });
        };

        options.features.gaming.freesmlauncher.enable = lib.mkOption {
          default = false;
          description = "Enable FreesmLauncher (Prism Launcher fork for Minecraft).";
          type = lib.types.bool;
        };
      };
  };
}
