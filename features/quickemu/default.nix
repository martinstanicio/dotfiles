_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        pkgs,
        ...
      }:
      lib.mkIf osConfig.features.quickemu.enable {
        home.packages = with pkgs; [
          quickemu
        ];
      };

    nixos.default =
      {
        config,
        lib,
        ...
      }:
      let
        normalUsers = builtins.attrNames (lib.filterAttrs (_: user: user.isNormalUser) config.users.users);
      in
      {
        config = lib.mkIf config.features.quickemu.enable {
          users.groups.kvm.members = normalUsers;
          virtualisation.spiceUSBRedirection.enable = true;
        };
        options.features.quickemu.enable = lib.mkOption {
          default = false;
          description = "Enable Quickemu with QEMU/KVM virtualization.";
          type = lib.types.bool;
        };
      };
  };
}
