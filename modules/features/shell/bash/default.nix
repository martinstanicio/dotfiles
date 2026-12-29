_: {
  features.shell.available = [ "bash" ];

  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        ...
      }:
      lib.mkIf osConfig.features.shell.bash.enable {
        programs = {
          bash = {
            enable = true;
            enableCompletion = true;
          };
          television.builtinChannels = [ "bash-history" ];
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
        config = lib.mkMerge [
          (lib.mkIf (config.features.shell.default == "bash") {
            features.shell = {
              bash.enable = lib.mkDefault true;
              resolved.package = pkgs.bashInteractive;
            };
          })

          (lib.mkIf config.features.shell.bash.enable {
            preservation.preserveAt."/persist".users = config.features.preservation.perUser (_: {
              files = [
                ".bash_history"
              ];
            });

            programs.bash.enable = true;
          })
        ];

        options.features.shell.bash.enable = lib.mkOption {
          default = false;
          description = "Enable bash (GNU Bourne-Again SHell).";
          type = lib.types.bool;
        };
      };
  };
}
