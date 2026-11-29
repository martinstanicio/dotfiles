{
  config,
  inputs,
  lib,
  ...
}: {
  imports = [
    {home-manager.sharedModules = [inputs.nix-index-database.homeModules.default];}
  ];

  config = lib.mkIf config.features.comma.enable {
    home-manager.sharedModules = [
      {
        programs.nix-index-database.comma.enable = true;
      }
    ];
  };

  options.features.comma.enable = lib.mkOption {
    default = false;
    description = "Enable comma (run software without installing it, powered by nix-index-database).";
    type = lib.types.bool;
  };
}
