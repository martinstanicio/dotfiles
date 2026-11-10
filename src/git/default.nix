{
  name,
  username,
  ...
}: {
  imports = [
    ../ssh
  ];

  environment.shellAliases = {
    ga = "git add";
    gb = "git branch";
    gc = "git commit";
    gcm = "git commit -m";
    gd = "git diff";
    gcl = "git clone";
    gl = "git log --oneline";
    gm = "git merge";
    gp = "git push";
    gs = "git status --short";
    gu = "git pull --rebase";
  };

  home-manager.users.${username}.programs.git = {
    enable = true;
    settings = {
      advice = {
        addEmptyPathspec = false;
        pushNonFastForward = false;
        statusHints = false;
      };
      gpg.format = "ssh";
      init.defaultBranch = "main";
      log.abbrevCommit = true;
      pull.default = "current";
      push = {
        autoSetupRemote = true;
        default = "current";
        followTags = true;
      };
      status = {
        branch = true;
        showStash = true;
      };
      "url \"git@github.com:\"".insteadOf = "gh:";
      "url \"git@github.com:martinstanicio/\"".insteadOf = "ms:";
      user = {
        name = name;
        email = "57376220+martinstanicio@users.noreply.github.com";
      };
    };
    signing = {
      key = "~/.ssh/id_ed25519.pub";
      signByDefault = true;
    };
  };
}
