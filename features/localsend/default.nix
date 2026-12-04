_: {
  flake.modules.nixos.default =
    {
      config,
      lib,
      ...
    }:
    let
      normalUsers = builtins.attrNames (lib.filterAttrs (_: user: user.isNormalUser) config.users.users);
    in
    {
      config = lib.mkIf config.features.localsend.enable {
        preservation.preserveAt."/persist".users = lib.genAttrs normalUsers (_: {
          directories = [
            ".local/share/org.localsend.localsend_app"
          ];
        });

        programs.localsend.enable = true;
      };

      options.features.localsend.enable = lib.mkOption {
        default = false;
        description = "Enable LocalSend (cross-platform local file sharing app).";
        type = lib.types.bool;
      };
    };
}
