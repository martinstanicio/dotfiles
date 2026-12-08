_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        ...
      }:
      lib.mkIf osConfig.features.lazygit.enable {
        programs = {
          lazygit = {
            enable = true;
            enableBashIntegration = osConfig.features.bash.enable;
            enableFishIntegration = osConfig.features.fish.enable;
          };
          noctalia.settings.theme.templates.community_ids = [ "lazygit" ];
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
        config = lib.mkIf config.features.lazygit.enable {
          preservation.preserveAt."/persist".users = lib.genAttrs normalUsers (_: {
            directories = [
              ".local/state/lazygit"
            ];
          });
        };

        options.features.lazygit.enable = lib.mkOption {
          default = false;
          description = "Enable lazygit (simple terminal UI for git commands).";
          type = lib.types.bool;
        };
      };
  };
}
