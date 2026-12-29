_: {
  flake-file.inputs.sops-nix = {
    url = "github:mic92/sops-nix";
    inputs.nixpkgs.follows = "nixpkgs";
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
        inputs.sops-nix.nixosModules.sops
      ];

      config = lib.mkIf config.features.sops.enable {
        environment.systemPackages = with pkgs; [
          age
          mkpasswd
          sops
        ];

        features.sops = {
          access-tokens.enable = lib.mkDefault true;
          nix-signing.enable = lib.mkDefault true;
        };

        nix.settings = {
          extra-substituters = [ "https://cache.thalheim.io" ];
          extra-trusted-public-keys = [
            "cache.thalheim.io-1:R7msbosLEZKrxk/lKxf9BTjOOH7Ax3H0Qj0/6wiHOgc="
          ];
        };

        preservation.preserveAt."/persist".directories = lib.mkIf config.features.preservation.enable [
          {
            directory = dirOf config.features.sops.ageKeyFile;
            inInitrd = true;
            mode = "0700";
          }
        ];

        sops = {
          age.keyFile = config.features.sops.ageKeyFile;
          defaultSopsFile = "${inputs.self}/secrets.yaml";
        };
      };

      options.features.sops = {
        ageKeyFile = lib.mkOption {
          default = "/var/lib/sops-nix/key.txt";
          description = "Path to the single age private key used to decrypt sops secrets.";
          type = lib.types.str;
        };

        enable = lib.mkOption {
          default = false;
          description = "Enable sops-nix secrets management.";
          type = lib.types.bool;
        };
      };
    };

  perSystem =
    { pkgs, ... }:
    {
      devShellPackages = with pkgs; [
        age
        mkpasswd
        sops
      ];
    };
}
