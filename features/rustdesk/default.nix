_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        pkgs,
        ...
      }:
      lib.mkIf osConfig.features.rustdesk.enable {
        home.packages = with pkgs; [
          rustdesk-flutter
        ];
      };

    nixos.default =
      {
        config,
        lib,
        ...
      }:
      let
        normalUsers = builtins.attrNames (lib.filterAttrs (_: user: user.isNormalUser) config.users.users);
      in
      {
        config = lib.mkIf config.features.rustdesk.enable {
          preservation.preserveAt."/persist".users = lib.genAttrs normalUsers (_: {
            directories = [
              ".config/rustdesk"
              ".local/share/rustdesk"
            ];
          });
        };

        options.features.rustdesk.enable = lib.mkOption {
          default = false;
          description = "Enable RustDesk (remote desktop client).";
          type = lib.types.bool;
        };
      };
  };
}
