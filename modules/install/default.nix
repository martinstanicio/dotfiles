_: {
  perSystem =
    { pkgs, ... }:
    let
      installScript = pkgs.writeShellApplication {
        name = "install";
        runtimeInputs = with pkgs; [
          coreutils
          nix
          nixos-anywhere
        ];
        text = builtins.readFile ./install.sh;
      };
    in
    {
      apps.install = {
        type = "app";
        program = "${installScript}/bin/install";
      };
    };
}
