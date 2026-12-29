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
      {
        config = lib.mkIf config.features.quickemu.enable {
          users.groups.kvm.members = config.users.enabledUsers;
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
