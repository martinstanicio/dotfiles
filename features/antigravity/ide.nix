{ inputs, ... }: {
  flake.modules = {
    homeManager.default =
      {
        config,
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
              browserProfileDir = "${config.xdg.configHome}/BraveSoftware/Brave-Origin";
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
      {
        config = lib.mkIf config.features.antigravity.ide.enable {
          preservation.preserveAt."/persist".users = config.features.preservation.perUser (
            { relativePath, user, ... }:
            {
              directories = [
                ".antigravity-ide"
                "${relativePath user.xdg.configHome}/Antigravity IDE"
                ".gemini"
              ];
            }
          );
        };

        options.features.antigravity.ide.enable = lib.mkOption {
          default = false;
          description = "Enable Google Antigravity IDE.";
          type = lib.types.bool;
        };
      };
  };
}
