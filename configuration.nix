{
  inputs,
  pkgs,
  ...
}: let
  noctalia = inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default;
in {
  imports = [
    ./hardware-configuration.nix
  ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  environment = {
    shellAliases = {
      la = "ls -A";
      ll = "ls -la";
      ls = "ls --color=auto";
    };

    systemPackages = with pkgs; [
      alacritty
      alejandra
      bat
      brave
      brightnessctl
      btop
      cowsay
      ddcutil
      fastfetch
      fd
      fzf
      nautilus
      niri
      nixd
      noctalia
      ripgrep
      spotify
      tealdeer
      tree
      xclip
      xwayland-satellite
      yazi
      zoxide
    ];
  };

  fonts = {
    enableDefaultPackages = true;

    packages = with pkgs; [
      fira-sans
      fira-code
    ];
    # ==
    fontconfig = {
      enable = true;
      defaultFonts = {
        monospace = ["Fira Code"];
        sansSerif = ["Fira Sans"];
      };
    };
  };

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
    settings = {
      General = {
        Experimental = true;
      };
    };
  };

  i18n = {
    defaultLocale = "en_US.UTF-8";

    extraLocaleSettings = {
      LC_TIME = "es_AR.UTF-8";
      LC_MONETARY = "es_AR.UTF-8";
      LC_NUMERIC = "es_AR.UTF-8";
      LC_MEASUREMENT = "es_AR.UTF-8";
      LC_PAPER = "es_AR.UTF-8";
    };
  };

  networking = {
    hostName = "demersus";
    networkmanager.enable = true;
  };

  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = ["nix-command" "flakes"];

  security.pam.services.greetd.enableGnomeKeyring = true;

  services = {
    gnome.gnome-keyring.enable = true;
    power-profiles-daemon.enable = true;
    udev.extraRules = ''
      ACTION=="add|change", \
        SUBSYSTEM=="power_supply", \
        KERNEL=="BAT*", \
        RUN+="${pkgs.coreutils}/bin/chgrp battery_ctl /sys$devpath/charge_control_end_threshold", \
        RUN+="${pkgs.coreutils}/bin/chmod 0664 /sys$devpath/charge_control_end_threshold"
    '';
    upower.enable = true;
  };

  system.stateVersion = "26.05";

  time.timeZone = "America/Argentina/Buenos_Aires";

  programs = {
    fish = {
      enable = true;
      interactiveShellInit = ''
        set fish_greeting
      '';
    };
    niri.enable = true;
    noctalia-greeter = {
      enable = true;
      settings = {
        session.default = "niri";
        user.default = "martin";
      };
    };
    vim = {
      enable = true;
      defaultEditor = true;
    };
    xwayland.enable = true;
  };

  users = {
    groups.battery_ctl = {};

    users.martin = {
      isNormalUser = true;
      extraGroups = ["wheel" "networkmanager" "battery_ctl"];
      shell = pkgs.fish;
    };
  };
}
