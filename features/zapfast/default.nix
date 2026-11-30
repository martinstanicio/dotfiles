{
  config,
  lib,
  pkgs,
  ...
}: let
  normalUsers = builtins.attrNames (
    lib.filterAttrs (_: user: user.isNormalUser) config.users.users
  );
in {
  config = lib.mkIf config.features.zapfast.enable {
    features.gnome-keyring.enable = lib.mkDefault true;

    home-manager.sharedModules = [
      {
        home.packages = with pkgs; [
          zapfast
        ];

        programs.noctalia.settings.theme.templates.community_ids = ["zapfast"];
      }
    ];

    preservation.preserveAt."/persist".users = lib.genAttrs normalUsers (_: {
      directories = [
        ".config/zapfast"
        ".local/share/zapfast"
        ".local/state/zapfast"
      ];
    });
  };

  options.features.zapfast.enable = lib.mkOption {
    default = false;
    description = "Enable ZapFast (fast native WhatsApp client).";
    type = lib.types.bool;
  };
}
