{
  config,
  lib,
  pkgs,
  username,
  homeDirectory,
  ...
}: {
  imports = [
    ./battery
    ./bluetooth
    ./desktop/niri
    ./desktop/noctalia
    ./desktop/noctalia/greeter
    ./editor/vim
    ./editor/vscode
    ./fonts/fira
    ./git
    ./hardware
    ./i18n
    ./keepassxc
    ./network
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

  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = ["nix-command" "flakes"];

  system.stateVersion = "26.05";

  users.users.${username} = {
    isNormalUser = true;
    extraGroups = ["wheel"];
  };
}
