{
  config,
  lib,
  pkgs,
  ...
}: {
  config = lib.mkIf config.features.bash.enable {
    home-manager.sharedModules = [
      {
        programs.bash = {
          enable = true;
          enableCompletion = true;
        };
      }
    ];

    programs.bash.enable = true;

    users.defaultUserShell = lib.mkDefault pkgs.bash;
  };

  options.features.bash.enable = lib.mkOption {
    default = false;
    description = "Enable bash (GNU Bourne-Again SHell).";
    type = lib.types.bool;
  };
}
