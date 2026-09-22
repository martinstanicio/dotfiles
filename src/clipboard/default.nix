{pkgs, ...}: {
  environment = {
    shellAliases = {
      ccopy = "wl-copy";
      cpaste = "wl-paste";
    };

    systemPackages = with pkgs; [
      wl-clipboard
    ];
  };
}
