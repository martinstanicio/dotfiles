_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        pkgs,
        ...
      }:
      lib.mkIf osConfig.features.glow.enable {
        home.packages = with pkgs; [
          glow
        ];
        programs.noctalia.settings.theme.templates.community_ids = [ "glow" ];
      };

    nixos.default = { lib, ... }: {
      options.features.glow.enable = lib.mkOption {
        default = false;
        description = "Enable Glow (terminal markdown renderer).";
        type = lib.types.bool;
      };
    };
  };
}
