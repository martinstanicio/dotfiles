{
  config,
  lib,
  ...
}: let
  normalUsers = builtins.attrNames (
    lib.filterAttrs (_: user: user.isNormalUser) config.users.users
  );
in {
  config = lib.mkIf config.features.keepassxc.enable {
    home-manager.sharedModules = [
      {
        programs.keepassxc.enable = true;
      }
    ];

    preservation.preserveAt."/persist".users = lib.genAttrs normalUsers (_: {
      directories = [
        ".config/keepassxc"
        ".local/state/keepassxc"
      ];
    });
  };

  options.features.keepassxc.enable = lib.mkOption {
    default = false;
    description = "Enable KeePassXC (cross-platform password manager).";
    type = lib.types.bool;
  };
}
