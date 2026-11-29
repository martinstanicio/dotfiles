{
  config,
  inputs,
  lib,
  ...
}: let
  normalUsers = builtins.attrNames (
    lib.filterAttrs (_: user: user.isNormalUser) config.users.users
  );
in {
  imports = [
    inputs.preservation.nixosModules.default
  ];

  config = lib.mkIf config.features.preservation.enable {
    boot.initrd.systemd.services.rollback = lib.mkIf config.features.disko.enable {
      after = ["dev-disk-by\\x2dpartlabel-disk\\x2dmain\\x2droot.device"];
      before = ["sysroot.mount"];
      description = "Rollback btrfs root subvolume to a clean state";
      script = builtins.readFile ./rollback.sh;
      serviceConfig.Type = "oneshot";
      unitConfig.DefaultDependencies = "no";
      wantedBy = ["initrd.target"];
    };

    disko.devices.disk.main.content.partitions.root.content.subvolumes."@persist" =
      lib.mkIf config.features.disko.enable {
        mountOptions = ["compress=zstd" "noatime"];
        mountpoint = "/persist";
      };

    fileSystems."/persist".neededForBoot = true;

    preservation = {
      enable = true;

      preserveAt."/persist" = {
        directories = [
          "/var/lib/bluetooth"
          {
            directory = "/var/lib/nixos";
            inInitrd = true;
          }
          "/var/lib/power-profiles-daemon"
          "/var/lib/systemd/coredump"
          "/var/lib/systemd/rfkill"
          "/var/lib/systemd/timers"
        ];

        files = [
          {
            file = "/etc/machine-id";
            inInitrd = true;
          }
        ];

        users = lib.genAttrs normalUsers (_: {
          commonMountOptions = ["x-gvfs-hide"];
          directories = [
            ".local/state/nix"
            ".local/state/wireplumber"
            "Documents"
            "Downloads"
            "Pictures"
            "Projects"
          ];
        });
      };
    };

    systemd.suppressedSystemUnits = [
      "systemd-machine-id-commit.service"
    ];
  };

  options.features.preservation.enable = lib.mkOption {
    default = false;
    description = "Enable preservation (btrfs root rollback and declarative state persistence).";
    type = lib.types.bool;
  };
}
