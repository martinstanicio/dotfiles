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

    nixos.default = { lib, ... }: {
      options.features.qbittorrent.enable = lib.mkOption {
        default = false;
        description = "Enable qBittorrent (BitTorrent client).";
        type = lib.types.bool;
      };
    };
  };
}
