_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        ...
      }:
      lib.mkIf osConfig.features.lazydocker.enable {
        programs = {
          lazydocker.enable = true;
          noctalia.settings.theme.templates.community_ids = [ "lazydocker" ];
        };
      };

    nixos.default =
      { lib, ... }:
      {
        options.features.lazydocker.enable = lib.mkOption {
          default = false;
          description = "Enable lazydocker (simple terminal UI for docker and docker-compose).";
          type = lib.types.bool;
        };
      };
  };
}
