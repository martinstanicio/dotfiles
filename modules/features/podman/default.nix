_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        pkgs,
        ...
      }:
      lib.mkIf osConfig.features.podman.enable {
        programs.television = {
          builtinChannels = [
            "podman-containers"
            "podman-images"
            "podman-networks"
            "podman-volumes"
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
        pkgs,
        ...
      }:
      {
        config = lib.mkIf config.features.podman.enable {
          environment.systemPackages = with pkgs; [
            podman-compose
          ];

          features.lazydocker.enable = lib.mkDefault true;

          preservation.preserveAt."/persist" = {
            directories = [
              "/var/lib/containers"
            ];

            users = config.features.preservation.perUser (
              { relativePath, user, ... }:
              {
                directories = [
                  "${relativePath user.xdg.configHome}/containers"
                  "${relativePath user.xdg.dataHome}/containers"
                ];
              }
            );
          };

          users = {
            groups.podman.members = config.users.enabledUsers;
            users = lib.genAttrs config.users.enabledUsers (_: {
              autoSubUidGidRange = lib.mkDefault true;
            });
          };

          virtualisation = {
            oci-containers.backend = lib.mkDefault "podman";
            podman = {
              defaultNetwork.settings.dns_enabled = true;
              dockerCompat = lib.mkDefault (!config.features.docker.enable);
              dockerSocket.enable = lib.mkDefault (!config.features.docker.enable);
              enable = true;
            };
          };
        };

        options.features.podman.enable = lib.mkOption {
          default = false;
          description = "Enable Podman container runtime.";
          type = lib.types.bool;
        };
      };
  };
}
