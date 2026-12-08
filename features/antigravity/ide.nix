{ inputs, ... }: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        pkgs,
        ...
      }:
      let
        basePkg = inputs.antigravity-nix.packages.${pkgs.stdenv.hostPlatform.system}.google-antigravity-ide;

        package =
          if osConfig.features.brave-origin.enable then
            basePkg.override {
              browserPkg = pkgs.brave-origin;
              browserProfileDir = "$HOME/.config/BraveSoftware/Brave-Origin";
            }
          else
            basePkg;
      in
      lib.mkIf osConfig.features.antigravity.ide.enable {
        home.packages = [ package ] ++ lib.optional osConfig.features.noctalia.shell.enable pkgs.jq;
        programs.noctalia.settings.theme.templates.community_ids = [ "antigravity" ];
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
        config = lib.mkIf config.features.antigravity.ide.enable {
          preservation.preserveAt."/persist".users = lib.genAttrs normalUsers (_: {
            directories = [
              ".antigravity-ide"
              ".config/Antigravity IDE"
              ".gemini"
            ];
          });
        };

        options.features.antigravity.ide.enable = lib.mkOption {
          default = false;
          description = "Enable Google Antigravity IDE.";
          type = lib.types.bool;
        };
      };
  };
}
