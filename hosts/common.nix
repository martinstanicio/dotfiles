{
  config,
  lib,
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
    bat.enable = lib.mkDefault true;
    eza.enable = lib.mkDefault true;
    fish.enable = lib.mkDefault true;
  };

  home-manager = {
    sharedModules = [
      {home.stateVersion = lib.mkDefault config.system.stateVersion;}
    ];
    useGlobalPkgs = lib.mkDefault true;
    useUserPackages = lib.mkDefault true;
  };

  nix.settings.experimental-features = [
    "flakes"
    "nix-command"
  ];

  system.stateVersion = lib.mkDefault "26.11";
}
