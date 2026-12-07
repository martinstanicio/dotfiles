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
      config = lib.mkIf config.features.docker.enable {
        features.lazydocker.enable = lib.mkDefault true;

        preservation.preserveAt."/persist" = {
          directories = [
            "/var/lib/docker"
          ];

          users = lib.genAttrs normalUsers (_: {
            directories = [
              ".docker"
            ];
          });
        };

        users.groups.docker.members = normalUsers;

        virtualisation.docker.enable = true;
      };

      options.features.docker.enable = lib.mkOption {
        default = false;
        description = "Enable Docker container runtime.";
        type = lib.types.bool;
      };
    };
}
