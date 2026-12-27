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
        browser = osConfig.features.browser.resolved;

        package =
          if browser.package != null && browser.chromiumProfileDir != null then
            basePkg.override {
              browserPkg = browser.package;
              browserProfileDir = "${config.xdg.configHome}/${browser.chromiumProfileDir}";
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
          features.gnome-keyring.enable = lib.mkDefault true;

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
