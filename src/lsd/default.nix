{pkgs, ...}: {
  environment = {
    shellAliases = {
      la = "lsd --almost-all --classify --group-directories-first";
      ll = "lsd --almost-all --classify --git --group-directories-first --long";
      llt = "lsd --almost-all --classify --git --group-directories-first --long --tree";
      ls = "lsd --classify --group-directories-first";
      lt = "lsd --classify --group-directories-first --tree";
    };

    systemPackages = with pkgs; [
      lsd
    ];
  };
}
