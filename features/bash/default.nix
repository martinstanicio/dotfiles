{ ... }: {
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
      let
        normalUsers = builtins.attrNames (lib.filterAttrs (_: user: user.isNormalUser) config.users.users);
      in
      {
        config = lib.mkIf config.features.bash.enable {
          preservation.preserveAt."/persist".users = lib.genAttrs normalUsers (_: {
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
