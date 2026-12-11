_: {
  flake-file.inputs.nixos-wsl = {
    inputs.nixpkgs.follows = "nixpkgs";
    url = "github:nix-community/NixOS-WSL/main";
  };

  flake.modules.nixos.default =
    {
      config,
      inputs,
      lib,
      pkgs,
      ...
    }:
    {
      imports = [
        inputs.nixos-wsl.nixosModules.default
      ];

      config = lib.mkIf config.features.wsl.enable {
        environment.systemPackages = with pkgs; [
          wget
        ];

        programs.nix-ld.enable = lib.mkDefault true;

        wsl = {
          defaultUser = lib.mkDefault config.features.wsl.defaultUser;
          docker-desktop.enable = lib.mkDefault (!config.features.docker.enable);
          enable = true;
          useWindowsDriver = lib.mkDefault true;
        };
      };

      options.features.wsl = {
        defaultUser = lib.mkOption {
          description = "Default WSL user.";
          type = lib.types.enum config.users.enabledUsers;
        };

        enable = lib.mkOption {
          default = false;
          description = "Enable NixOS-WSL integration.";
          type = lib.types.bool;
        };
      };
    };
}
