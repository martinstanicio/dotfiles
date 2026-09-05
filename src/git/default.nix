{
  name,
  email,
  username,
  ...
}: {
  imports = [
    ../ssh
  ];

  home-manager.users.${username}.programs.git = {
    enable = true;
    settings = {
      init.defaultBranch = "main";
      user = {
        name = name;
        email = email;
      };
      gpg.format = "ssh";
      push.autoSetupRemote = true;
    };
    signing = {
      key = "~/.ssh/id_ed25519.pub";
      signByDefault = true;
    };
  };
}
