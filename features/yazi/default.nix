_: {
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
            keymap.mgr.prepend_keymap = [
              {
                desc = "Compress with ouch";
                on = [ "C" ];
                run = "plugin ouch";
              }
            ];
            plugins = {
              inherit (pkgs.yaziPlugins) glow ouch;
            };
            settings = {
              mgr.sort_dir_first = true;
              plugin.prepend_previewers = [
                {
                  run = "glow";
                  url = "*.md";
                }
                {
                  mime = "application/{*zip,tar,bzip2,7z*,rar,xz,zstd,java-archive}";
                  run = "ouch";
                }
              ];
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
