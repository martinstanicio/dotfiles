{
  config,
  lib,
  pkgs,
  username,
  homeDirectory,
  hostname,
  ...
}: {
  imports = [
    ./battery
    ./bluetooth
    ./editor/vim
    ./editor/vscode
    ./fonts/fira
    ./git
    ./hardware
    ./i18n
    ./keepassxc
    ./niri
    ./noctalia
    ./noctalia/greeter
    ./onlyoffice
    ./shell/fish
    ./zapzap
  ];

  boot = {
    kernelParams = lib.mkForce [];
    loader = {
      efi.canTouchEfiVariables = true;
      systemd-boot.enable = true;
    };
  };

  environment.systemPackages = with pkgs; [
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
    nixd
    ripgrep
    spotify
    tealdeer
    tree
    xclip
    xwayland-satellite
    yazi
    zoxide
  ];

  home-manager = {
    backupFileExtension = "backup";
    useGlobalPkgs = true;
    useUserPackages = true;

    users.${username}.home = {
      username = username;
      homeDirectory = homeDirectory;
      stateVersion = config.system.stateVersion;
    };
  };

  networking = {
    hostName = hostname;
    networkmanager.enable = true;
  };

  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = ["nix-command" "flakes"];

  programs.xwayland.enable = true;

  system.stateVersion = "26.05";

  users.users.${username} = {
    isNormalUser = true;
    extraGroups = ["wheel" "networkmanager"];
  };
}
