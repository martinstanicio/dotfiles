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
    users.users.martin = {
      description = "Martin Stanicio";
      extraGroups = ["wheel"];
      initialPassword = "martin";
      isNormalUser = true;
    };
  };
}
