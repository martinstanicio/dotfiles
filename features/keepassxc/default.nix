{
  config,
  lib,
  ...
}: {
  config = lib.mkIf config.features.keepassxc.enable {
    home-manager.sharedModules = [
      {
        programs.keepassxc.enable = true;
      }
    ];
  };

  options.features.keepassxc.enable = lib.mkOption {
    default = false;
    description = "Enable KeePassXC (cross-platform password manager).";
    type = lib.types.bool;
  };
}
