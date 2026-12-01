{ ... }: {
  flake.modules.nixos.default =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      config = lib.mkIf config.features.fonts.enable {
        fonts = {
          fontconfig = {
            defaultFonts = {
              monospace = [ "FiraCode Nerd Font" ];
              sansSerif = [ "Fira Sans" ];
            };
            enable = true;
          };

          packages = with pkgs; [
            fira
            nerd-fonts.fira-code
          ];
        };
      };

      options.features.fonts.enable = lib.mkOption {
        default = false;
        description = "Enable system fonts (Fira Sans and FiraCode Nerd Font).";
        type = lib.types.bool;
      };
    };
}
