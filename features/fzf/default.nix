_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        ...
      }:
      lib.mkIf osConfig.features.fzf.enable {
        programs = {
          fzf.enable = true;
          noctalia.settings.theme.templates.community_ids = [ "fzf" ];
        };
      };

    nixos.default = { lib, ... }: {
      options.features.fzf.enable = lib.mkOption {
        default = false;
        description = "Enable fzf (command-line fuzzy finder).";
        type = lib.types.bool;
      };
    };
  };
}
