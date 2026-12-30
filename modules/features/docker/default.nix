_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        pkgs,
        ...
      }:
      lib.mkIf osConfig.features.docker.enable {
        programs.television = {
          builtinChannels = [
            "docker-compose"
            "docker-containers"
            "docker-images"
            "docker-networks"
            "docker-volumes"
          ];
          extraPackages = with pkgs; [
            jq
          ];
        };
      };

    nixos.default =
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

          virtualisation = {
            docker.enable = true;
            oci-containers.backend = lib.mkIf (!config.features.podman.enable) (lib.mkDefault "docker");
          };
        };

        options.features.docker.enable = lib.mkOption {
          default = false;
          description = "Enable Docker container runtime.";
          type = lib.types.bool;
        };
      };
  };
}
