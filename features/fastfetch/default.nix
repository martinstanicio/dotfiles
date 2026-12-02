{ ... }: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        ...
      }:
      lib.mkIf osConfig.features.fastfetch.enable {
        programs = {
          fastfetch.enable = true;
          noctalia.settings.theme.templates.community_ids = [ "fastfetch" ];
        };
      };

    nixos.default = { lib, ... }: {
      options.features.fastfetch.enable = lib.mkOption {
        default = false;
        description = "Enable Fastfetch (fast system information tool).";
        type = lib.types.bool;
      };
    };
  };
}
