{pkgs, ...}: {
  imports = [
    ./hardware-configuration.nix
  ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "demersus";

  networking.networkmanager.enable = true;
  networking.wireless.enable = true;

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
    settings = {
      General = {
        Experimental = true;
      };
    };
  };

  time.timeZone = "America/Argentina/Buenos_Aires";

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

  services = {
    desktopManager.plasma6.enable = true;
    displayManager.sddm = {
      enable = true;
      wayland.enable = true;
    };
  };

  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = ["nix-command" "flakes"];

  users.users.martin = {
    isNormalUser = true;
    extraGroups = ["wheel"];
    packages = [];
    shell = pkgs.fish;
  };

  environment.systemPackages = with pkgs; [
    alacritty
    alejandra
    bat
    brave
    btop
    cowsay
    fastfetch
    keepassxc
    nixd
    spotify
    tealdeer
    tree
    vim
    vscode.fhs
    xclip
    zapzap
  ];

  programs.fish.enable = true;
  programs.ssh.startAgent = true;

  environment.shellAliases = {
    ls = "ls --color=auto";
    ll = "ls -la";
    la = "ls -A";
  };

  system.stateVersion = "26.05";
}
