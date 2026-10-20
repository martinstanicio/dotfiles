{
  inputs,
  config,
  lib,
  username,
  ...
}: {
  imports = [
    inputs.noctalia-greeter.nixosModules.default
  ];

  security.pam.services.greetd.enableGnomeKeyring = config.services.gnome.gnome-keyring.enable;

  services = {
    displayManager.noctalia-greeter = {
      enable = true;
      settings = {
        user.default = username;
        session.default = lib.mkDefault "niri";
        appearance = {
          hide_logo = true;
          scheme_selector_position = "hidden";
        };
      };
    };

    gnome.gnome-keyring.enable = lib.mkDefault true;
  };
}
