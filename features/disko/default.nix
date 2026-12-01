{ ... }: {
  flake-file.inputs.disko = {
    inputs.nixpkgs.follows = "nixpkgs";
    url = "github:nix-community/disko";
  };

  flake.modules.nixos.default =
    {
      config,
      inputs,
      lib,
      ...
    }:
    {
      imports = [
        inputs.disko.nixosModules.disko
      ];

      config = lib.mkIf config.features.disko.enable {
        boot = {
          initrd.supportedFilesystems = [ "btrfs" ];

          loader =
            if config.features.disko.bootMode == "bios" then
              {
                grub.enable = true;
              }
            else
              {
                efi.canTouchEfiVariables = true;
                systemd-boot.enable = true;
              };
        };

        disko.devices = {
          disk.main = {
            content = {
              partitions =
                (
                  if config.features.disko.bootMode == "bios" then
                    {
                      boot = {
                        priority = 1;
                        size = "1M";
                        type = "EF02";
                      };

                      bootfs = {
                        content = {
                          format = "ext4";
                          mountpoint = "/boot";
                          type = "filesystem";
                        };
                        size = "1G";
                      };
                    }
                  else
                    {
                      ESP = {
                        content = {
                          format = "vfat";
                          mountOptions = [ "umask=0077" ];
                          mountpoint = "/boot";
                          type = "filesystem";
                        };
                        size = "1G";
                        type = "EF00";
                      };
                    }
                )
                // {
                  swap = {
                    content = {
                      discardPolicy = "both";
                      resumeDevice = true;
                      type = "swap";
                    };
                    size = config.features.disko.swapSize;
                  };

                  root = {
                    content = {
                      extraArgs = [ "-f" ];
                      subvolumes = {
                        "@log" = {
                          mountOptions = [
                            "compress=zstd"
                            "noatime"
                          ];
                          mountpoint = "/var/log";
                        };
                        "@nix" = {
                          mountOptions = [
                            "compress=zstd"
                            "noatime"
                          ];
                          mountpoint = "/nix";
                        };
                        "@root" = {
                          mountOptions = [
                            "compress=zstd"
                            "noatime"
                          ];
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
            device = config.features.disko.device;
            type = "disk";
          };
        };

        fileSystems."/var/log".neededForBoot = true;
      };

      options.features.disko = {
        bootMode = lib.mkOption {
          default = "uefi";
          description = "Firmware boot mode for the disko layout and bootloader (uefi or bios).";
          type = lib.types.enum [
            "uefi"
            "bios"
          ];
        };

        device = lib.mkOption {
          description = "Disk device path (preferably /dev/disk/by-id/...) for the disko btrfs layout.";
          type = lib.types.str;
        };

        enable = lib.mkOption {
          default = false;
          description = "Enable declarative btrfs disk partitioning with disko.";
          type = lib.types.bool;
        };

        swapSize = lib.mkOption {
          default = "16G";
          description = "Size of the swap partition.";
          type = lib.types.str;
        };
      };
    };
}
