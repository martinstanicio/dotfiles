{
  config,
  inputs,
  ...
}:
let
  selfConfig = config;
  inherit (inputs) nixpkgs;
in
{
  flake-file.inputs.nuschtos-search.url = "github:nuschtos/search";

  perSystem =
    { pkgs, system, ... }:
    {
      packages.docs =
        let
          eval = nixpkgs.lib.evalModules {
            modules = [
              selfConfig.flake.modules.nixos.default
              {
                config._module.check = false;
                options._module.args = nixpkgs.lib.mkOption { internal = true; };
              }
            ];
            specialArgs = {
              inherit inputs pkgs;
              modulesPath = "${nixpkgs}/nixos/modules";
            };
          };
          optionsJSON =
            (pkgs.nixosOptionsDoc {
              inherit (eval) options;
              transformOptions =
                opt:
                if
                  opt.loc != [ ]
                  && builtins.elem (builtins.head opt.loc) [
                    "features"
                    "users"
                  ]
                  && builtins.any (d: nixpkgs.lib.hasPrefix (toString ../.) (toString d)) opt.declarations
                then
                  opt
                  // {
                    declarations = map (
                      d: nixpkgs.lib.removeSuffix ", via option flake.modules.nixos.default" (toString d)
                    ) opt.declarations;
                  }
                else
                  opt // { visible = false; };
              warningsAreErrors = false;
            }).optionsJSON
            + "/share/doc/nixos/options.json";
        in
        inputs.nuschtos-search.packages.${system}.mkSearch {
          inherit optionsJSON;
          hashLocation = true;
          title = "Dotfiles";
          urlPrefix = "https://github.com/martinstanicio/dotfiles/blob/main/";
        };
    };
}
