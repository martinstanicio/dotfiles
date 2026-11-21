{pkgs, ...}: {
  environment = {
    shellAliases = {
      la = "lsd --almost-all --classify --group-directories-first";
      ll = "lsd --almost-all --classify --group-directories-first --long";
      ls = "lsd --classify --group-directories-first";
    };

    systemPackages = with pkgs; [
      lsd
    ];
  };
}
