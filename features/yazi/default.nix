{ ... }: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        pkgs,
        ...
      }:
      lib.mkIf osConfig.features.yazi.enable {
        programs = {
          noctalia.settings.theme.templates.community_ids = [ "yazi" ];
          yazi = {
            enable = true;
            enableBashIntegration = osConfig.features.bash.enable;
            enableFishIntegration = osConfig.features.fish.enable;
            extraPackages = with pkgs; [
              glow
              ouch
            ];
            settings.mgr = {
              show_hidden = true;
              sort_dir_first = true;
            };
          };
        };
      };

    nixos.default = { lib, ... }: {
      options.features.yazi.enable = lib.mkOption {
        default = false;
        description = "Enable yazi (blazing fast terminal file manager written in Rust).";
        type = lib.types.bool;
      };
    };
  };
}
