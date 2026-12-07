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
          gcl = "git clone";
          gcm = "git commit -m";
          gd = "git diff";
          gl = "git log --oneline";
          gm = "git merge";
          gp = "git push";
          gs = "git status --short";
          gsw = "git switch";
          gu = "git pull --rebase";
        };

        programs.git = {
          enable = true;
          settings = {
            advice = {
              addEmptyPathspec = false;
              pushNonFastForward = false;
              statusHints = false;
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
