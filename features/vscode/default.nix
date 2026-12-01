{ ... }: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        pkgs,
        ...
      }:
      lib.mkIf osConfig.features.vscode.enable {
        programs = {
          noctalia.settings.theme.templates.community_ids = [ "vscode" ];
          vscode = {
            argvSettings = {
              enable-crash-reporter = false;
              password-store = lib.mkIf osConfig.features.gnome-keyring.enable "gnome-libsecret";
            };
            enable = true;
            package = pkgs.vscode.fhs;
          };
        };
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
        config = lib.mkIf config.features.vscode.enable {
          features.gnome-keyring.enable = lib.mkDefault true;

          preservation.preserveAt."/persist".users = lib.genAttrs normalUsers (_: {
            directories = [
              ".config/Code"
              ".vscode-shared"
              ".vscode"
            ];
          });
        };

        options.features.vscode.enable = lib.mkOption {
          default = false;
          description = "Enable Visual Studio Code with FHS environment.";
          type = lib.types.bool;
        };
      };
  };
}
