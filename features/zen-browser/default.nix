{ inputs, ... }: {
  flake-file.inputs.zen-browser = {
    inputs = {
      home-manager.follows = "home-manager";
      nixpkgs.follows = "nixpkgs";
    };
    url = "github:0xc000022070/zen-browser-flake";
  };

  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        ...
      }:
      {
        imports = [
          inputs.zen-browser.homeModules.default
        ];

        config = lib.mkIf osConfig.features.zen-browser.enable {
          programs = {
            noctalia.settings.theme.templates.community_ids = [ "zen-browser" ];
            zen-browser.enable = true;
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
        config = lib.mkIf config.features.zen-browser.enable {
          preservation.preserveAt."/persist".users = lib.genAttrs normalUsers (_: {
            directories = [
              ".config/zen"
            ];
          });
        };

        options.features.zen-browser.enable = lib.mkOption {
          default = false;
          description = "Enable Zen Browser.";
          type = lib.types.bool;
        };
      };
  };
}
