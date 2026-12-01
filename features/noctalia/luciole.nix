{ inputs, ... }: {
  flake-file.inputs.luciole = {
    inputs.nixpkgs.follows = "nixpkgs";
    url = "github:noctalia-dev/luciole";
  };

  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        ...
      }:
      {
        imports = [
          inputs.luciole.homeModules.default
        ];

        config = lib.mkIf osConfig.features.luciole.enable {
          programs = {
            luciole.enable = true;
            noctalia.settings.theme.templates.builtin_ids = [ "luciole" ];
          };
        };
      };

    nixos.default =
      {
        config,
        lib,
        ...
      }:
      {
        imports = [
          inputs.luciole.nixosModules.default
        ];

        config = lib.mkIf config.features.luciole.enable {
          features.gnome-keyring.enable = lib.mkDefault true;

          programs.luciole.enable = true;
          services.gvfs.enable = true;
        };

        options.features.luciole.enable = lib.mkOption {
          default = false;
          description = "Enable Luciole (native Wayland file manager).";
          type = lib.types.bool;
        };
      };
  };
}
