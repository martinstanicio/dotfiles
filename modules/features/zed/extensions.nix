_: {
  flake.modules.homeManager.default =
    {
      lib,
      osConfig,
      ...
    }:
    lib.mkIf osConfig.features.zed.enable {
      programs.zed-editor.extensions = [
        "material-icon-theme"
      ];
    };
}
