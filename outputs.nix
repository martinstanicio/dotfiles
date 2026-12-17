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

    mkHost =
      hostname:
      nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs; };
        modules = [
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
    flake.nixosConfigurations = nixpkgs.lib.genAttrs hosts mkHost;

    flake-file = {
      formatter = pkgs: pkgs.nixfmt-rs;
      inputs = {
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
      flake-file.flakeModules.default
      flake-parts.flakeModules.modules
      (import-tree ./features)
    ];

    perSystem =
      { config, pkgs, ... }:
      {
        options.devShellPackages = nixpkgs.lib.mkOption {
          type = nixpkgs.lib.types.listOf nixpkgs.lib.types.package;
          default = [ ];
          description = "Packages to include in the default devShell.";
        };

        config.devShells.default = pkgs.mkShell {
          packages = config.devShellPackages;
        };
      };

    systems = [
      "aarch64-linux"
      "x86_64-linux"
    ];
  }
)
