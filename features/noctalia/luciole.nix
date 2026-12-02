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

        config = lib.mkIf osConfig.features.noctalia.luciole.enable {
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

        config = lib.mkIf config.features.noctalia.luciole.enable {
          features.gnome-keyring.enable = lib.mkDefault true;
          programs.luciole.enable = true;
          security.polkit.enable = lib.mkDefault true;
          services = {
            avahi = {
              enable = lib.mkDefault true;
              nssmdns4 = lib.mkDefault true;
            };
            gvfs.enable = lib.mkDefault true;
            udisks2.enable = lib.mkDefault true;
          };
          xdg.portal = {
            config = lib.mkIf (!config.features.noctalia.umbriel.enable) {
              common."org.freedesktop.impl.portal.FileChooser" = [ "luciole" ];
            };
            enable = lib.mkDefault true;
            extraPortals = lib.optional (
              config.programs.luciole.package != null
            ) config.programs.luciole.package;
          };
        };

        options.features.noctalia.luciole.enable = lib.mkOption {
          default = false;
          description = "Enable Luciole (native Wayland file manager).";
          type = lib.types.bool;
        };
      };
  };
}
