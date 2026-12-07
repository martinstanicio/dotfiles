_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        ...
      }:
      lib.mkIf osConfig.features.qemu.enable {
        dconf.settings."org/virt-manager/virt-manager/connections" = {
          autoconnect = [ "qemu:///system" ];
          uris = [ "qemu:///system" ];
        };
      };
    nixos.default =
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
        config = lib.mkIf config.features.qemu.enable {
          environment.systemPackages = with pkgs; [
            quickemu
            virt-viewer
          ];
          networking.firewall.trustedInterfaces = [ "virbr0" ];
          preservation.preserveAt."/persist" = {
            directories = [
              "/var/lib/libvirt"
            ];
            users = lib.genAttrs normalUsers (_: {
              directories = [
                "VMs"
              ];
            });
          };
          programs.virt-manager.enable = true;
          users.groups = {
            kvm.members = normalUsers;
            libvirtd.members = normalUsers;
          };
          virtualisation = {
            libvirtd = {
              enable = true;
              onBoot = "ignore";
              onShutdown = "shutdown";
              qemu = {
                package = pkgs.qemu_kvm;
                swtpm.enable = true;
                vhostUserPackages = with pkgs; [
                  virtiofsd
                ];
              };
            };
            spiceUSBRedirection.enable = true;
          };
        };
        options.features.qemu.enable = lib.mkOption {
          default = false;
          description = "Enable QEMU/KVM virtualization with libvirt, virt-manager, and quickemu.";
          type = lib.types.bool;
        };
      };
  };
}
