{
  config,
  inputs,
  lib,
  ...
}: let
  normalUsers = builtins.attrNames (
    lib.filterAttrs (_: user: user.isNormalUser) config.users.users
  );
in {
  imports = [
    inputs.noctalia.nixosModules.default
    {home-manager.sharedModules = [inputs.noctalia.homeModules.default];}
  ];

  config = lib.mkIf config.features.noctalia-shell.enable {
    features.ddcci.enable = lib.mkDefault true;

    home-manager.sharedModules = [
      {
        programs.noctalia = {
          enable = true;
          settings = {
            audio.enable_sounds = true;
            brightness = {
              enable_ddcutil = config.features.ddcci.enable;
              minimum_brightness = 0.1;
              sync_all_monitors = true;
            };
            desktop_widget.enable = false;
            osd.kinds.media = false;
            shell.telemetry_enabled = false;
            theme = {
              mode = "dark";
              templates.enable_builtin_templates = true;
            };
          };
          systemd.enable = true;
        };
      }
    ];

    preservation.preserveAt."/persist".users = lib.genAttrs normalUsers (_: {
      directories = [
        ".local/share/noctalia"
        ".local/state/noctalia"
      ];
    });

    programs.noctalia = {
      enable = true;
      recommendedServices.enable = true;
    };
  };

  options.features.noctalia-shell.enable = lib.mkOption {
    default = false;
    description = "Enable Noctalia Shell (lightweight Wayland shell and bar).";
    type = lib.types.bool;
  };
}
