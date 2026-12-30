_: {
  flake.modules.nixos.default =
    {
      config,
      lib,
      ...
    }:
    let
      configurationLimit = 10;
      defaultUser = "martin";
    in
    {
      config = {
        boot.loader = {
          grub.configurationLimit = lib.mkDefault configurationLimit;
          systemd-boot.configurationLimit = lib.mkDefault configurationLimit;
        };

        console.useXkbConfig = true;

        features = {
          noctalia = {
            greeter.defaultUser = lib.mkDefault defaultUser;
            shell.displays."MK22X7100" = {
              height = 1080.0;
              width = 1920.0;
            };
          };
          shell.default = lib.mkDefault "fish";
          wsl.defaultUser = lib.mkDefault defaultUser;
        };

        hardware.bluetooth.powerOnBoot = lib.mkDefault false;

        home-manager = {
          backupFileExtension = "backup";
          overwriteBackup = true;
          sharedModules = [
            {
              home.stateVersion = lib.mkDefault config.system.stateVersion;
              programs.umbriel.settings = {
                general.xwayland_primary_output = "TMN MK22X7100 000000000000";
                output = {
                  "TMN MK22X7100 000000000000" = {
                    focus_at_startup = true;
                    mode = "1920x1080@74.986";
                    position = [
                      0
                      (-1080)
                    ];
                  };
                  eDP-1.position = [
                    0
                    0
                  ];
                };
              };
              xdg = {
                enable = true;
                userDirs = {
                  createDirectories = true;
                  enable = true;
                };
              };
            }
          ];
          useGlobalPkgs = lib.mkDefault true;
          useUserPackages = lib.mkDefault true;
        };

        i18n = {
          defaultLocale = lib.mkDefault "en_US.UTF-8";

          extraLocaleSettings = lib.mkDefault {
            LC_MEASUREMENT = "es_AR.UTF-8";
            LC_MONETARY = "es_AR.UTF-8";
            LC_PAPER = "es_AR.UTF-8";
            LC_TIME = "es_AR.UTF-8";
          };
        };

        nix = {
          gc = {
            automatic = lib.mkDefault true;
            dates = lib.mkDefault "weekly";
            options = lib.mkDefault "--delete-older-than 14d";
          };

          optimise = {
            automatic = lib.mkDefault true;
            dates = lib.mkDefault "weekly";
          };

          settings.experimental-features = [
            "flakes"
            "nix-command"
          ];
        };

        nixpkgs.config.allowUnfree = true;

        security.sudo.extraConfig = ''
          Defaults lecture = never
        '';

        services.xserver.xkb = lib.mkDefault {
          layout = "us";
          variant = "altgr-intl";
        };

        system.stateVersion = lib.mkDefault "26.11";

        time.timeZone = lib.mkDefault "America/Argentina/Buenos_Aires";
      };

      options.users.enabledUsers = lib.mkOption {
        default = builtins.attrNames (lib.filterAttrs (_: user: user.enable) config.features.users);
        description = "List of enabled users.";
        readOnly = true;
        type = lib.types.listOf lib.types.str;
      };
    };
}
