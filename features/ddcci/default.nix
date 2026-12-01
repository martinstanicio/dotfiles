{ ... }: {
  flake.modules.nixos.default =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      normalUsers = builtins.attrNames (lib.filterAttrs (_: user: user.isNormalUser) config.users.users);
    in
    {
      config = lib.mkIf config.features.ddcci.enable {
        environment.systemPackages = with pkgs; [
          ddcutil
        ];

        hardware.i2c.enable = true;

        users.groups.i2c.members = normalUsers;
      };

      options.features.ddcci.enable = lib.mkOption {
        default = false;
        description = "Enable DDC/CI external monitor brightness control (ddcutil and i2c).";
        type = lib.types.bool;
      };
    };
}
