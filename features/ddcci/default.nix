_: {
  flake.modules.nixos.default =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      config = lib.mkIf config.features.ddcci.enable {
        environment.systemPackages = with pkgs; [
          ddcutil
        ];

        hardware.i2c.enable = true;

        users.groups.i2c.members = config.users.enabledUsers;
      };

      options.features.ddcci.enable = lib.mkOption {
        default = false;
        description = "Enable DDC/CI external monitor brightness control (ddcutil and i2c).";
        type = lib.types.bool;
      };
    };
}
