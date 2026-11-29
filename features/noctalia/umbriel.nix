{
  config,
  inputs,
  lib,
  ...
}: {
  imports = [
    inputs.umbriel.nixosModules.default
    {home-manager.sharedModules = [inputs.umbriel.homeModules.default];}
  ];

  config = lib.mkIf config.features.umbriel.enable {
    home-manager.sharedModules = [
      {
        programs = {
          noctalia.settings.theme.templates.builtin_ids = ["umbriel"];
          umbriel = {
            enable = true;
            settings.general.xwayland = true;
          };
        };
      }
    ];

    programs.umbriel.enable = true;
  };

  options.features.umbriel.enable = lib.mkOption {
    default = false;
    description = "Enable Umbriel (Wayland compositor built on wlroots).";
    type = lib.types.bool;
  };
}
