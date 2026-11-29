{
  config,
  lib,
  pkgs,
  ...
}: {
  config = lib.mkIf config.features.yazi.enable {
    home-manager.sharedModules = [
      {
        programs = {
          noctalia.settings.theme.templates.community_ids = ["yazi"];
          yazi = {
            enable = true;
            enableBashIntegration = config.features.bash.enable;
            enableFishIntegration = config.features.fish.enable;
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
      }
    ];
  };

  options.features.yazi.enable = lib.mkOption {
    default = false;
    description = "Enable yazi (blazing fast terminal file manager written in Rust).";
    type = lib.types.bool;
  };
}
