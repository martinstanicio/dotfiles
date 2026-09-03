{
  pkgs,
  username,
  ...
}: {
  imports = [../.];

  home-manager.users.${username}.programs.yazi.enableFishIntegration = true;

  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      set fish_greeting
    '';
  };

  users.users.${username}.shell = pkgs.fish;
}
