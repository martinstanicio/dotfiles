_: {
  flake.modules = {
    homeManager.default =
      {
        config,
        lib,
        osConfig,
        pkgs,
        ...
      }:
      {
        config = lib.mkIf osConfig.features.television.enable {
          programs = {
            nix-search-tv.enable = true;
            television = {
              builtinChannels = [
                "channels"
                "dirs"
                "env"
                "files"
                "journal"
                "man-pages"
                "mounts"
                "path"
                "ports"
                "procs"
                "systemd-units"
                "text"
              ];
              enable = true;
              extraPackages = with pkgs; [
                bat
                fd
                ripgrep
              ];
            };
          };

          xdg.configFile = lib.listToAttrs (
            map (
              name:
              lib.nameValuePair "television/cable/${name}.toml" {
                source = "${pkgs.television.src}/cable/unix/${name}.toml";
              }
            ) (lib.unique config.programs.television.builtinChannels)
          );
        };

        options.programs.television.builtinChannels = lib.mkOption {
          default = [ ];
          description = "Upstream television cable channels to install from television's source.";
          type = lib.types.listOf lib.types.str;
        };
      };

    nixos.default =
      {
        config,
        lib,
        ...
      }:
      {
        config = lib.mkIf config.features.television.enable {
          preservation.preserveAt."/persist".users = config.features.preservation.perUser (
            { relativePath, user, ... }:
            {
              directories = [
                "${relativePath user.xdg.cacheHome}/nix-search-tv"
                "${relativePath user.xdg.dataHome}/television"
              ];
            }
          );
        };

        options.features.television.enable = lib.mkOption {
          default = false;
          description = "Enable television (blazing fast general purpose fuzzy finder TUI) with nix-search-tv.";
          type = lib.types.bool;
        };
      };
  };
}
