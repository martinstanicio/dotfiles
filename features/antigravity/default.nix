_: {
  flake.modules.nixos.default =
    {
      config,
      lib,
      ...
    }:
    {
      config = lib.mkIf config.features.antigravity.enable {
        features.antigravity = {
          app.enable = lib.mkDefault true;
          cli.enable = lib.mkDefault true;
          ide.enable = lib.mkDefault true;
        };
      };

      options.features.antigravity.enable = lib.mkOption {
        default = false;
        description = "Enable all Google Antigravity tools (app, cli, and ide).";
        type = lib.types.bool;
      };
    };
}
