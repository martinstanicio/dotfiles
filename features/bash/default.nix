_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        ...
      }:
      lib.mkIf osConfig.features.bash.enable {
        programs.bash = {
          enable = true;
          enableCompletion = true;
        };
      };

    nixos.default =
      {
        config,
        lib,
        pkgs,
        ...
      }:
      {
        config = lib.mkIf config.features.bash.enable {
          preservation.preserveAt."/persist".users = config.features.preservation.perUser (_: {
            files = [
              ".bash_history"
            ];
          });

          programs.bash.enable = true;

          users.defaultUserShell = lib.mkDefault pkgs.bash;
        };

        options.features.bash.enable = lib.mkOption {
          default = false;
          description = "Enable bash (GNU Bourne-Again SHell).";
          type = lib.types.bool;
        };
      };
  };
}
