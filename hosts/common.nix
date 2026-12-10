{
  config,
  lib,
  pkgs,
  ...
}:
let
  configurationLimit = 10;
  email = "57376220+martinstanicio@users.noreply.github.com";
  githubUsername = "martinstanicio";
  initials = "ms";
  name = "Martin Stanicio";
  username = "martin";
in
{
  config = {
    boot.loader = {
      grub.configurationLimit = lib.mkDefault configurationLimit;
      systemd-boot.configurationLimit = lib.mkDefault configurationLimit;
    };

    console.useXkbConfig = true;

    features = {
      bash.enable = lib.mkDefault true;
      bat.enable = lib.mkDefault true;
      comma.enable = lib.mkDefault true;
      eza.enable = lib.mkDefault true;
      fastfetch.enable = lib.mkDefault true;
      fish.enable = lib.mkDefault true;
      fzf.enable = lib.mkDefault true;
      git.enable = lib.mkDefault true;
      noctalia.shell.displays."MK22X7100" = {
        height = 1080.0;
        width = 1920.0;
      };
      sops.enable = lib.mkDefault true;
      starship.enable = lib.mkDefault true;
      tealdeer.enable = lib.mkDefault true;
      yazi.enable = lib.mkDefault true;
      zoxide.enable = lib.mkDefault true;
    };

    hardware.bluetooth.powerOnBoot = lib.mkDefault false;

    home-manager = {
      backupFileExtension = "backup";
      overwriteBackup = true;
      sharedModules = [
        {
          home = {
            shellAliases.nrs = "sudo nixos-rebuild switch --flake";
            stateVersion = lib.mkDefault config.system.stateVersion;
          };
          programs.umbriel.settings.output."TMN MK22X7100 000000000000".mode = "1920x1080@74.986";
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
      users.${username} = {
        home = {
          homeDirectory = "/home/${username}";
          inherit username;
        };

        programs.git.settings = {
          url.${
            if config.features.ssh.enable then
              "git@github.com:${githubUsername}/"
            else
              "https://github.com/${githubUsername}/"
          }.insteadOf =
            "${initials}:";
          user = { inherit email name; };
        };
      };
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

    services = {
      displayManager.noctalia-greeter = {
        passwordless-sync-users = [ username ];
        settings.user.default = username;
      };

      xserver.xkb = lib.mkDefault {
        layout = "us";
        variant = "altgr-intl";
      };
    };

    system.stateVersion = lib.mkDefault "26.11";

    time.timeZone = lib.mkDefault "America/Argentina/Buenos_Aires";

    users = {
      defaultUserShell = pkgs.fish;
      users.${username} = {
        description = name;
        extraGroups = [ "wheel" ];
        initialPassword = username;
        isNormalUser = true;
      };
    };

    wsl.defaultUser = lib.mkDefault username;
  };

  options.users.normalUsers = lib.mkOption {
    default = builtins.attrNames (lib.filterAttrs (_: user: user.isNormalUser) config.users.users);
    description = "List of normal (non-system) user names.";
    readOnly = true;
    type = lib.types.listOf lib.types.str;
  };
}
