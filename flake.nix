{
  inputs = {
    antigravity-nix = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:jacopone/antigravity-nix";
    };
    disko = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:nix-community/disko";
    };
    flake-parts = {
      inputs.nixpkgs-lib.follows = "nixpkgs";
      url = "github:hercules-ci/flake-parts";
    };
    home-manager = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:nix-community/home-manager";
    };
    import-tree.url = "github:denful/import-tree";
    luciole = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:noctalia-dev/luciole";
    };
    nix-index-database = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:nix-community/nix-index-database";
    };
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    noctalia = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:noctalia-dev/noctalia";
    };
    noctalia-community-plugins = {
      flake = false;
      url = "github:noctalia-dev/community-plugins";
    };
    noctalia-greeter = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:noctalia-dev/noctalia-greeter";
    };
    noctalia-official-plugins = {
      flake = false;
      url = "github:noctalia-dev/official-plugins";
    };
    preservation.url = "github:nix-community/preservation";
    umbriel = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:noctalia-dev/umbriel";
    };
  };

  outputs = {
    flake-parts,
    home-manager,
    import-tree,
    nixpkgs,
    ...
  } @ inputs:
    flake-parts.lib.mkFlake {inherit inputs;} ({config, ...}: let
      hosts = builtins.attrNames (
        nixpkgs.lib.filterAttrs (_: type: type == "directory") (builtins.readDir ./hosts)
      );

      mkHost = hostname:
        nixpkgs.lib.nixosSystem {
          specialArgs = {inherit inputs;};
          modules = [
            {
              home-manager.sharedModules = [config.flake.modules.homeManager.default];
              networking.hostName = hostname;
            }
            config.flake.modules.nixos.default
            home-manager.nixosModules.home-manager
            ./hosts/common.nix
            ./hosts/${hostname}
          ];
        };
    in {
      flake.nixosConfigurations = nixpkgs.lib.genAttrs hosts mkHost;

      imports = [
        flake-parts.flakeModules.modules
        (import-tree ./features)
      ];

      systems = [
        "aarch64-linux"
        "x86_64-linux"
      ];
    });
}
