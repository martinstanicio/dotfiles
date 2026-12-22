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
            enableNushellIntegration = osConfig.features.nushell.enable;
            extraPackages = with pkgs; [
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
              git = lib.mkIf osConfig.features.git.enable {
                package = pkgs.yaziPlugins.git;
                setup = true;
              };
              ouch = pkgs.yaziPlugins.ouch;
              piper = pkgs.yaziPlugins.piper;
              starship = lib.mkIf osConfig.features.starship.enable {
                package = pkgs.yaziPlugins.starship;
                setup = true;
              };
            };
            settings = {
              mgr.sort_dir_first = true;
              plugin = {
                prepend_fetchers = lib.mkIf osConfig.features.git.enable [
                  {
                    group = "git";
                    run = "git";
                    url = "*";
                  }
                  {
                    group = "git";
                    run = "git";
                    url = "*/";
                  }
                ];
                prepend_previewers = [
                  {
                    mime = "application/{*zip,tar,bzip2,7z*,rar,xz,zstd,java-archive}";
                    run = "ouch";
                  }
                ]
                ++ lib.optional osConfig.features.glow.enable {
                  run =
                    if osConfig.features.noctalia.shell.enable then
                      ''piper -- CLICOLOR_FORCE=1 glow -w=$w -s="$HOME/.config/glow/noctalia.json" "$1"''
                    else
                      ''piper -- CLICOLOR_FORCE=1 glow -w=$w "$1"'';
                  url = "*.md";
                };
              };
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
