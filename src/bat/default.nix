{pkgs, ...}: {
  environment = {
    shellAliases = {
      cat = "bat";
    };

    systemPackages = with pkgs; [
      bat
    ];
  };
}
