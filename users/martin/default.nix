{
  config,
  lib,
  ...
}: {
  options.users.martin = {
    enable = lib.mkOption {
      default = false;
      description = "Enable user martin.";
      type = lib.types.bool;
    };
  };

  config = lib.mkIf config.users.martin.enable {
    home-manager.users.martin.home = {
      homeDirectory = "/home/martin";
      username = "martin";
    };

    users.users.martin = {
      description = "Martin Stanicio";
      extraGroups = ["wheel"];
      initialPassword = "martin";
      isNormalUser = true;
    };
  };
}
