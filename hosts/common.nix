{
  config,
  lib,
  pkgs,
  ...
}: {
  boot.loader = {
    efi.canTouchEfiVariables = lib.mkDefault true;
    systemd-boot = {
      configurationLimit = lib.mkDefault 10;
      enable = lib.mkDefault true;
    };
  };

  features = {
    bash.enable = lib.mkDefault true;
    bat.enable = lib.mkDefault true;
    comma.enable = lib.mkDefault true;
    eza.enable = lib.mkDefault true;
    fish.enable = lib.mkDefault true;
    fonts.enable = lib.mkDefault true;
    fzf.enable = lib.mkDefault true;
    starship.enable = lib.mkDefault true;
    tealdeer.enable = lib.mkDefault true;
    yazi.enable = lib.mkDefault true;
    zoxide.enable = lib.mkDefault true;
  };

  home-manager = {
    sharedModules = [
      {home.stateVersion = lib.mkDefault config.system.stateVersion;}
    ];
    useGlobalPkgs = lib.mkDefault true;
    useUserPackages = lib.mkDefault true;
    users.martin.home = {
      homeDirectory = "/home/martin";
      username = "martin";
    };
  };

  nix.settings.experimental-features = [
    "flakes"
    "nix-command"
  ];

  nixpkgs.config.allowUnfree = true;

  services.displayManager.noctalia-greeter = {
    passwordless-sync-users = ["martin"];
    settings.user.default = "martin";
  };

  system.stateVersion = lib.mkDefault "26.11";

  users = {
    defaultUserShell = pkgs.fish;
    users.martin = {
      description = "Martin Stanicio";
      extraGroups = ["wheel"];
      initialPassword = "martin";
      isNormalUser = true;
    };
  };
}
