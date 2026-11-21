{
  config,
  pkgs,
  name,
  username,
  homeDirectory,
  hostname,
  ...
}: {
  imports = [
    ./antigravity
    ./bat
    ./battery
    ./bluetooth
    ./clipboard
    ./comma
    ./ddcci
    ./desktop/niri
    ./desktop/noctalia
    ./desktop/noctalia/greeter
    ./dev/cpp
    ./dev/nix
    ./dev/nub
    ./dev/uv
    ./docker
    ./eza
    ./file-manager/nautilus
    ./file-manager/yazi
    ./flash-drives/exfat
    ./flash-drives/ntfs
    ./flash-drives/vfat
    ./fonts/fira
    ./gamemode
    ./gaming
    ./garbage-collector
    ./git
    ./gtk
    ./hardware
    ./i18n
    ./keepassxc
    ./keyboard
    ./network
    ./onlyoffice
    ./pgadmin
    ./piper
    ./rclone
    ./screen-mirroring
    ./shell/fish
    ./storage
    ./store-optimiser
    ./vesktop
    ./vim
    ./vscode
    ./xdg
    ./zapzap
  ];

  boot.loader = {
    efi.canTouchEfiVariables = true;
    systemd-boot = {
      configurationLimit = 10;
      enable = true;
    };
  };

  environment = {
    shellAliases.nrs = "sudo nixos-rebuild switch --flake ~/dotfiles#${hostname}";

    systemPackages = with pkgs; [
      brave-origin
      brightnessctl
      btop
      celluloid
      cowsay
      fastfetch
      fd
      ffmpeg
      fzf
      gnome-calculator
      insomnia
      kitty
      loupe
      obsidian
      ouch
      ripgrep
      spotify
      tealdeer
      texliveFull
      tree
      zoxide
    ];
  };

  home-manager = {
    backupFileExtension = "bak";
    useGlobalPkgs = true;
    useUserPackages = true;

    users.${username}.home = {
      username = username;
      homeDirectory = homeDirectory;
      stateVersion = config.system.stateVersion;
    };
  };

  networking.hostName = hostname;

  nixpkgs.config.allowUnfree = true;

  nix.settings.experimental-features = ["nix-command" "flakes"];

  services = {
    fwupd.enable = true;
    fstrim.enable = true;
  };

  system.stateVersion = "26.05";

  users.users.${username} = {
    isNormalUser = true;
    description = name;
    extraGroups = ["wheel"];
  };
}
