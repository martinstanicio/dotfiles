{ ... }: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        ...
      }:
      lib.mkIf osConfig.features.zoxide.enable {
        home.shellAliases.cd = "z";

        programs.zoxide = {
          enable = true;
          enableBashIntegration = osConfig.features.bash.enable;
          enableFishIntegration = osConfig.features.fish.enable;
        };
      };

    nixos.default =
      {
        config,
        lib,
        ...
      }:
      let
        normalUsers = builtins.attrNames (lib.filterAttrs (_: user: user.isNormalUser) config.users.users);
      in
      {
        config = lib.mkIf config.features.zoxide.enable {
          preservation.preserveAt."/persist".users = lib.genAttrs normalUsers (_: {
            directories = [
              ".local/share/zoxide"
            ];
          });
        };

        options.features.zoxide.enable = lib.mkOption {
          default = false;
          description = "Enable zoxide (a smarter cd command).";
          type = lib.types.bool;
        };
      };
  };
}
