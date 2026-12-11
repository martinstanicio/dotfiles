_: {
  flake.modules.nixos.default =
    {
      config,
      lib,
      ...
    }:
    {
      config = lib.mkIf config.features.docker.enable {
        features.lazydocker.enable = lib.mkDefault true;

        preservation.preserveAt."/persist" = {
          directories = [
            "/var/lib/docker"
          ];

          users = config.features.preservation.perUser (_: {
            directories = [
              ".docker"
            ];
          });
        };

        users.groups.docker.members = config.users.enabledUsers;

        virtualisation.docker.enable = true;
      };

      options.features.docker.enable = lib.mkOption {
        default = false;
        description = "Enable Docker container runtime.";
        type = lib.types.bool;
      };
    };
}
