_: {
  flake-file.inputs.preservation.url = "github:nix-community/preservation";

  flake.modules.nixos.default =
    {
      config,
      inputs,
      lib,
      pkgs,
      ...
    }:
    {
      imports = [
        inputs.preservation.nixosModules.default
      ];

      config = lib.mkIf config.features.preservation.enable {
        boot.initrd.systemd.services.rollback = lib.mkIf config.features.disko.enable {
          after = [ "dev-disk-by\\x2dpartlabel-disk\\x2dmain\\x2droot.device" ];
          before = [ "sysroot.mount" ];
          description = "Rollback btrfs root subvolume to a clean state";
          script = builtins.readFile ./rollback.sh;
          serviceConfig.Type = "oneshot";
          unitConfig.DefaultDependencies = "no";
          wantedBy = [ "initrd.target" ];
        };

        disko.devices.disk.main.content.partitions.root.content.subvolumes."@persist" =
          lib.mkIf config.features.disko.enable
            {
              mountOptions = [
                "compress=zstd"
                "noatime"
              ];
              mountpoint = "/persist";
            };

        environment.systemPackages = with pkgs; [
          mkpasswd
        ];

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

            users = config.features.preservation.perUser (
              { relativePath, user, ... }:
              {
                commonMountOptions = [
                  "x-gvfs-hide"
                  "x-gvfs-trash"
                ];
                directories = [
                  "${relativePath user.xdg.stateHome}/nix"
                  "${relativePath user.xdg.stateHome}/wireplumber"
                  (relativePath user.xdg.userDirs.desktop)
                  (relativePath user.xdg.userDirs.documents)
                  (relativePath user.xdg.userDirs.download)
                  (relativePath user.xdg.userDirs.music)
                  (relativePath user.xdg.userDirs.pictures)
                  (relativePath user.xdg.userDirs.projects)
                  (relativePath user.xdg.userDirs.publicShare)
                  (relativePath user.xdg.userDirs.templates)
                  (relativePath user.xdg.userDirs.videos)
                ];
              }
            );
          };
        };

        systemd.suppressedSystemUnits = [
          "systemd-machine-id-commit.service"
        ];

        users.mutableUsers = false;
      };

      options = {
        features.preservation = {
          enable = lib.mkOption {
            default = false;
            description = "Enable preservation (btrfs root rollback and declarative state persistence).";
            type = lib.types.bool;
          };

          perUser = lib.mkOption {
            default =
              fn:
              lib.genAttrs config.users.enabledUsers (
                username:
                let
                  user = config.home-manager.users.${username};
                  relativePath = lib.removePrefix "${user.home.homeDirectory}/";
                in
                fn {
                  inherit relativePath user username;
                }
              );
            description = "Helper to generate per-user preservation config for all normal users.";
            readOnly = true;
            type = lib.types.functionTo (lib.types.attrsOf lib.types.anything);
          };
        };

        users.users = lib.mkOption {
          type = lib.types.attrsOf (
            lib.types.submodule (user: {
              config = lib.mkIf (config.features.preservation.enable && user.config.isNormalUser) {
                hashedPasswordFile = lib.mkDefault "/persist/passwords/${user.config.name}";
                initialPassword = lib.mkForce null;
              };
            })
          );
        };
      };
    };
}
