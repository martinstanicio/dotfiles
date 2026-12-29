_: {
  flake.modules.nixos.default =
    {
      config,
      lib,
      ...
    }:
    {
      config = lib.mkIf (config.features.sops.enable && config.features.sops.access-tokens.enable) {
        nix.extraOptions = ''
          !include ${config.sops.templates.access-tokens.path}
        '';

        sops = {
          secrets.github-access-token = { };

          templates.access-tokens = {
            content = ''
              access-tokens = github.com=${config.sops.placeholder.github-access-token}
            '';
            group = "wheel";
            mode = "0440";
          };
        };
      };

      options.features.sops.access-tokens.enable = lib.mkOption {
        default = false;
        description = "Enable Nix access-tokens configuration via sops.";
        type = lib.types.bool;
      };
    };
}
