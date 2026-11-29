{
  config,
  inputs,
  lib,
  ...
}: {
  imports = [
    inputs.luciole.nixosModules.default
    {home-manager.sharedModules = [inputs.luciole.homeModules.default];}
  ];

  config = lib.mkIf config.features.luciole.enable {
    features.gnome-keyring.enable = lib.mkDefault true;

    home-manager.sharedModules = [
      {
        programs = {
          luciole.enable = true;
          noctalia.settings.theme.templates.builtin_ids = ["luciole"];
        };
      }
    ];

    programs.luciole.enable = true;
    services.gvfs.enable = true;
  };

  options.features.luciole.enable = lib.mkOption {
    default = false;
    description = "Enable Luciole (native Wayland file manager).";
    type = lib.types.bool;
  };
}
