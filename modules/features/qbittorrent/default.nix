_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        pkgs,
        ...
      }:
      lib.mkIf osConfig.features.qbittorrent.enable {
        home.packages = with pkgs; [
          qbittorrent
        ];
        programs.noctalia.settings.theme.templates.community_ids = [ "qbittorrent" ];
      };

    nixos.default =
      {
        config,
        lib,
        ...
      }:
      {
        config = lib.mkIf config.features.qbittorrent.enable {
          preservation.preserveAt."/persist".users = config.features.preservation.perUser (
            { relativePath, user, ... }:
            {
              directories = [
                "${relativePath user.xdg.configHome}/qBittorrent"
                "${relativePath user.xdg.dataHome}/qBittorrent"
              ];
            }
          );
        };

        options.features.qbittorrent.enable = lib.mkOption {
          default = false;
          description = "Enable qBittorrent (BitTorrent client).";
          type = lib.types.bool;
        };
      };
  };
}
