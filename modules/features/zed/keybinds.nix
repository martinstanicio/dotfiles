_: {
  flake.modules.homeManager.default =
    {
      lib,
      osConfig,
      ...
    }:
    lib.mkIf osConfig.features.zed.enable {
      programs.zed-editor.userKeymaps = [
        {
          bindings."ctrl-w" = "pane::CloseActiveItem";
          context = "Pane";
        }
        {
          bindings."j k" = "vim::NormalBefore";
          context = "Editor && vim_mode == insert";
        }
      ];
    };
}
