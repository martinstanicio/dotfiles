_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        ...
      }:
      lib.mkIf osConfig.features.tmux.enable {
        programs = {
          noctalia.settings.theme.templates.community_ids = [ "tmux" ];
          television.builtinChannels = [
            "tmux-sessions"
            "tmux-windows"
          ];
          tmux = {
            enable = true;
            mouse = true;
            terminal = "tmux-256color";
          };
        };
      };

    nixos.default = { lib, ... }: {
      options.features.tmux.enable = lib.mkOption {
        default = false;
        description = "Enable tmux (terminal multiplexer).";
        type = lib.types.bool;
      };
    };
  };
}
