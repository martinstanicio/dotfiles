_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        ...
      }:
      lib.mkIf osConfig.features.git.enable {
        home.shellAliases = {
          ga = "git add";
          gb = "git branch";
          gc = "git commit";
          gca = "git commit --amend --no-edit";
          gcam = "git commit --amend --message";
          gcl = "git clone";
          gcm = "git commit --message";
          gd = "git diff";
          gf = "git fetch";
          gl = "git log --oneline";
          gm = "git merge";
          gp = "git push";
          gpf = "git push --force";
          gs = "git status --short";
          gsw = "git switch";
          gu = "git pull --rebase";
        };

        programs = {
          git = {
            enable = true;
            settings = {
              advice = {
                addEmptyPathspec = false;
                pushNonFastForward = false;
                statusHints = false;
              };
              gpg.ssh = lib.mkIf osConfig.features.ssh.enable {
                allowedSignersFile = osConfig.features.git.allowedSignersFile;
              };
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
              url.${if osConfig.features.ssh.enable then "git@github.com:" else "https://github.com/"}.insteadOf =
                "gh:";
            };
            signing = lib.mkIf osConfig.features.ssh.enable {
              format = "ssh";
              key = osConfig.features.git.signingKey;
              signByDefault = true;
            };
          };

          television.builtinChannels = [
            "git-branch"
            "git-deletions"
            "git-diff"
            "git-files"
            "git-log"
            "git-reflog"
            "git-remotes"
            "git-repos"
            "git-stash"
            "git-submodules"
            "git-tags"
            "git-worktrees"
            "recent-files"
          ];
        };
      };

    nixos.default =
      {
        config,
        lib,
        ...
      }:
      {
        config = lib.mkIf config.features.git.enable {
          features = {
            lazygit.enable = lib.mkDefault true;
            ssh.enable = lib.mkDefault true;
          };
        };

        options.features.git = {
          allowedSignersFile = lib.mkOption {
            default = "~/.ssh/allowed_signers";
            description = "Path to the SSH allowed signers file used for verifying Git signatures.";
            type = lib.types.str;
          };

          enable = lib.mkOption {
            default = false;
            description = "Enable Git version control configuration.";
            type = lib.types.bool;
          };

          signingKey = lib.mkOption {
            default = "~/.ssh/id_ed25519.pub";
            description = "Path to the SSH public key used for signing Git commits.";
            type = lib.types.str;
          };
        };
      };
  };
}
