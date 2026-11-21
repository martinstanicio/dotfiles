{pkgs, ...}: {
  environment = {
    shellAliases = {
      la = "eza --almost-all --classify --group-directories-first --no-quotes";
      ll = "eza --almost-all --classify --git --group-directories-first --long --no-quotes";
      ls = "eza --classify --group-directories-first --no-quotes";
      tree = "eza --classify --group-directories-first --no-quotes --tree";
    };

    systemPackages = with pkgs; [
      eza
    ];
  };
}
