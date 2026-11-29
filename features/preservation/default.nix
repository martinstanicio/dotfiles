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
    inputs.disko.nixosModules.disko
    inputs.preservation.nixosModules.default
  ];

  config = lib.mkIf config.features.preservation.enable {
    boot.initrd = {
      supportedFilesystems = ["btrfs"];
      systemd.services.rollback = {
        after = ["dev-disk-by\\x2dpartlabel-disk\\x2dmain\\x2droot.device"];
        before = ["sysroot.mount"];
        description = "Rollback btrfs root subvolume to a clean state";
        script = builtins.readFile ./rollback.sh;
        serviceConfig.Type = "oneshot";
        unitConfig.DefaultDependencies = "no";
        wantedBy = ["initrd.target"];
      };
    };

    disko.devices = {
      disk.main = {
        content = {
          partitions = {
            ESP = {
              content = {
                format = "vfat";
                mountOptions = ["umask=0077"];
                mountpoint = "/boot";
                type = "filesystem";
              };
              size = "1G";
              type = "EF00";
            };

            swap = {
              content = {
                discardPolicy = "both";
                resumeDevice = true;
                type = "swap";
              };
              size = config.features.preservation.swapSize;
            };

            root = {
              content = {
                extraArgs = ["-f"];
                subvolumes = {
                  "@log" = {
                    mountOptions = ["compress=zstd" "noatime"];
                    mountpoint = "/var/log";
                  };
                  "@nix" = {
                    mountOptions = ["compress=zstd" "noatime"];
                    mountpoint = "/nix";
                  };
                  "@persist" = {
                    mountOptions = ["compress=zstd" "noatime"];
                    mountpoint = "/persist";
                  };
                  "@root" = {
                    mountOptions = ["compress=zstd" "noatime"];
                    mountpoint = "/";
                  };
                };
                type = "btrfs";
              };
              size = "100%";
            };
          };
          type = "gpt";
        };
        device = config.features.preservation.device;
        type = "disk";
      };
    };

    fileSystems = {
      "/persist".neededForBoot = true;
      "/var/log".neededForBoot = true;
    };

    preservation = {
      enable = true;

      preserveAt."/persist" = {
        directories = [
          "/etc/NetworkManager/system-connections"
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
            {
              directory = ".ssh";
              mode = "0700";
            }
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

  options.features.preservation = {
    device = lib.mkOption {
      description = "Disk device path (preferably /dev/disk/by-id/...) for the disko btrfs layout.";
      type = lib.types.str;
    };

    enable = lib.mkOption {
      default = false;
      description = "Enable preservation (declarative btrfs impermanence with disko and preservation).";
      type = lib.types.bool;
    };

    swapSize = lib.mkOption {
      description = "Size of the swap partition.";
      type = lib.types.str;
    };
  };
}
