{
  config,
  lib,
  ...
}: {
  options.users.martin = {
    enable = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "Enable user martin.";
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
