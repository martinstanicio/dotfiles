inputs:
inputs.flake-parts.lib.mkFlake { inherit inputs; } (
  { config, ... }:
  let
    inherit (inputs)
      flake-file
      flake-parts
      home-manager
      import-tree
      nixpkgs
      ;

    users = builtins.attrNames (
      nixpkgs.lib.filterAttrs (_: type: type == "directory") (builtins.readDir ./users)
    );

    hosts = builtins.attrNames (
      nixpkgs.lib.filterAttrs (_: type: type == "directory") (builtins.readDir ./hosts)
    );

    mkClanMachine = hostname: {
      imports = [
        {
          home-manager.sharedModules = [ config.flake.modules.homeManager.default ];
          networking.hostName = hostname;
          nix = {
            nixPath = [ "nixpkgs=${inputs.nixpkgs}" ];
            registry.nixpkgs.flake = inputs.nixpkgs;
          };
        }
        home-manager.nixosModules.home-manager
        config.flake.modules.nixos.default
        ./common.nix
        ./hosts/${hostname}
      ]
      ++ map (username: ./users/${username}) users;
    };
  in
  {
    clan = {
      inventory.machines = {
        demersus.tags = [ "desktop" ];
        fiordland.tags = [ "laptop" ];
        macaroni.tags = [ "wsl" ];
      };

      machines = nixpkgs.lib.genAttrs hosts mkClanMachine;

      meta.name = "dotfiles";

      specialArgs = {
        inherit inputs;
      };
    };

    flake-file = {
      formatter = pkgs: pkgs.nixfmt-rs;
      inputs = {
        clan-core = {
          inputs = {
            flake-parts.follows = "flake-parts";
            nixpkgs.follows = "nixpkgs";
          };
          url = "https://git.clan.lol/clan/clan-core/archive/main.tar.gz";
        };
        flake-file.url = "github:denful/flake-file";
        flake-parts = {
          inputs.nixpkgs-lib.follows = "nixpkgs";
          url = "github:hercules-ci/flake-parts";
        };
        home-manager = {
          inputs.nixpkgs.follows = "nixpkgs";
          url = "github:nix-community/home-manager";
        };
        import-tree.url = "github:denful/import-tree";
        nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
      };
    };

    imports = [
      inputs.clan-core.flakeModules.default
      flake-file.flakeModules.default
      flake-parts.flakeModules.modules
      (import-tree ./features)
    ];

    perSystem =
      {
        config,
        inputs',
        pkgs,
        ...
      }:
      {
        options.devShellPackages = nixpkgs.lib.mkOption {
          type = nixpkgs.lib.types.listOf nixpkgs.lib.types.package;
          default = [ ];
          description = "Packages to include in the default devShell.";
        };

        config.devShells.default = pkgs.mkShell {
          packages = config.devShellPackages ++ [
            inputs'.clan-core.packages.clan-cli
          ];
        };
      };

    systems = [
      "aarch64-linux"
      "x86_64-linux"
    ];
  }
)
