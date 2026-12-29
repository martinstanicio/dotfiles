_: {
  flake.modules.nixos.default =
    {
      config,
      lib,
      ...
    }:
    {
      config = lib.mkIf config.features.localsend.enable {
        preservation.preserveAt."/persist".users = config.features.preservation.perUser (
          { relativePath, user, ... }:
          {
            directories = [
              "${relativePath user.xdg.dataHome}/org.localsend.localsend_app"
            ];
          }
        );

        programs.localsend.enable = true;
      };

      options.features.localsend.enable = lib.mkOption {
        default = false;
        description = "Enable LocalSend (cross-platform local file sharing app).";
        type = lib.types.bool;
      };
    };
}
