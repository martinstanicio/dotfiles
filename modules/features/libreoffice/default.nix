_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        pkgs,
        ...
      }:
      lib.mkIf osConfig.features.libreoffice.enable {
        home.packages = lib.optional osConfig.features.noctalia.shell.enable pkgs.zip;

        programs = {
          libreoffice.enable = true;
          noctalia.settings.theme.templates.community_ids = [ "libreoffice" ];
        };
      };

    nixos.default =
      {
        config,
        lib,
        ...
      }:
      {
        config = lib.mkIf config.features.libreoffice.enable {
          features.python.enable = lib.mkIf config.features.noctalia.shell.enable (lib.mkDefault true);

          preservation.preserveAt."/persist".users = config.features.preservation.perUser (
            { relativePath, user, ... }:
            {
              directories = [
                "${relativePath user.xdg.configHome}/libreoffice"
              ];
            }
          );
        };

        options.features.libreoffice.enable = lib.mkOption {
          default = false;
          description = "Enable LibreOffice (office suite).";
          type = lib.types.bool;
        };
      };
  };
}
