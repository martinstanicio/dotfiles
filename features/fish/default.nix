{
  config,
  lib,
  pkgs,
  ...
}: {
  config = lib.mkIf config.features.fish.enable {
    home-manager.sharedModules = [
      {
        programs.fish = {
          enable = true;
          interactiveShellInit = ''
            set fish_greeting
          '';
        };
      }
    ];

    programs.fish.enable = true;

    users.defaultUserShell = lib.mkDefault pkgs.fish;
  };

  options.features.fish.enable = lib.mkOption {
    default = false;
    description = "Enable fish (friendly interactive shell).";
    type = lib.types.bool;
  };
}
