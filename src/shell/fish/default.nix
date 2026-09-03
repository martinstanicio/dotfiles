{
  pkgs,
  username,
  ...
}: {
  imports = [../.];

  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      set fish_greeting
    '';
  };

  users.users.${username}.shell = pkgs.fish;
}
