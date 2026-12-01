{ ... }: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        ...
      }:
      lib.mkIf osConfig.features.fish.enable {
        programs.fish = {
          enable = true;
          interactiveShellInit = ''
            set fish_greeting
          '';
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
        config = lib.mkIf config.features.fish.enable {
          preservation.preserveAt."/persist".users = lib.genAttrs normalUsers (_: {
            directories = [
              ".local/share/fish"
            ];
          });

          programs.fish.enable = true;

          users.defaultUserShell = lib.mkDefault pkgs.fish;
        };

        options.features.fish.enable = lib.mkOption {
          default = false;
          description = "Enable fish (friendly interactive shell).";
          type = lib.types.bool;
        };
      };
  };
}
