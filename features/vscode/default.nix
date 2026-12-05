{ inputs, ... }: {
  flake-file.inputs.nix-vscode-extensions = {
    inputs.nixpkgs.follows = "nixpkgs";
    url = "github:nix-community/nix-vscode-extensions";
  };

  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        pkgs,
        ...
      }:
      lib.mkIf osConfig.features.vscode.enable {
        programs = {
          noctalia.settings.theme.templates.community_ids = [ "vscode" ];
          vscode = {
            argvSettings = {
              enable-crash-reporter = false;
              password-store = lib.mkIf osConfig.features.gnome-keyring.enable "gnome-libsecret";
            };
            enable = true;
            mutableExtensionsDir = true;
            profiles.default = {
              enableExtensionUpdateCheck = false;
              enableUpdateCheck = false;

              extensions = with pkgs.vscode-marketplace; [
                astral-sh.ty
                bradlc.vscode-tailwindcss
                charliermarsh.ruff
                davidanson.vscode-markdownlint
                dbaeumer.vscode-eslint
                esbenp.prettier-vscode
                james-yu.latex-workshop
                jnoortheen.nix-ide
                jolars.badness
                kdl-org.kdl
                ms-python.debugpy
                ms-python.python
                ms-python.vscode-python-envs
                ms-toolsai.jupyter
                ms-toolsai.jupyter-keymap
                ms-toolsai.jupyter-renderers
                ms-toolsai.vscode-jupyter-cell-tags
                ms-toolsai.vscode-jupyter-slideshow
                ms-vscode.cpptools
                noctalia.noctaliatheme
                pkief.material-icon-theme
                pkief.material-product-icons
                prisma.prisma
                redhat.vscode-xml
                tamasfe.even-better-toml
                vstirbu.vscode-mermaid-preview
              ];

              keybindings = [
                {
                  command = "workbench.action.nextEditor";
                  key = "ctrl+tab";
                }
                {
                  command = "workbench.action.previousEditor";
                  key = "ctrl+shift+tab";
                }
                {
                  command = "workbench.action.moveEditorToLeftGroup";
                  key = "ctrl+alt+h";
                }
                {
                  command = "workbench.action.moveEditorToBelowGroup";
                  key = "ctrl+alt+j";
                }
                {
                  command = "workbench.action.moveEditorToAboveGroup";
                  key = "ctrl+alt+k";
                }
                {
                  command = "workbench.action.moveEditorToRightGroup";
                  key = "ctrl+alt+l";
                }
                {
                  command = "-workbench.action.gotoLine";
                  key = "ctrl+g";
                }
                {
                  command = "workbench.scm.history.focus";
                  key = "ctrl+alt+g";
                }
                {
                  command = "workbench.action.chat.openInEditor";
                  key = "ctrl+shift+alt+i";
                }
                {
                  command = "workbench.action.toggleMaximizedAuxiliaryBar";
                  key = "ctrl+shift+alt+b";
                }
              ];

              languageSnippets = {
                python = {
                  "Competitive Programming Template" = {
                    body = [
                      "import sys"
                      ""
                      "sys.setrecursionlimit(2 * 10**5)"
                      ""
                      "input = sys.stdin.readline"
                      "print = sys.stdout.write"
                      ""
                      ""
                      "def solve() -> None:"
                      "    pass"
                      ""
                      ""
                      "def main() -> None:"
                      "    \${0:pass}"
                      ""
                      ""
                      "if __name__ == \"__main__\":"
                      "    main()"
                      ""
                    ];
                    isFileTemplate = true;
                    prefix = "cp";
                  };
                };
              };

              userSettings = {
                "[bibtex]" = {
                  "editor.defaultFormatter" = "jolars.badness";
                };
                "[markdown]" = {
                  "editor.defaultFormatter" = "DavidAnson.vscode-markdownlint";
                };
                "breadcrumbs.enabled" = false;
                "chat.editing.confirmEditRequestRemoval" = false;
                "chat.tips.enabled" = false;
                "chat.titleBar.openInAgentsWindow.enabled" = false;
                "css.lint.unknownAtRules" = "ignore";
                "editor.codeActionsOnSave" = {
                  "source.fixAll.biome" = "explicit";
                };
                "editor.fontLigatures" = true;
                "editor.formatOnSave" = true;
                "editor.minimap.enabled" = false;
                "explorer.confirmDelete" = false;
                "explorer.confirmDragAndDrop" = false;
                "files.exclude" = {
                  "**/__pycache__" = true;
                  "**/.ruff_cache" = true;
                };
                "files.insertFinalNewline" = true;
                "files.trimFinalNewlines" = true;
                "git.blame.editorDecoration.enabled" = false;
                "git.confirmSync" = false;
                "git.enableSmartCommit" = true;
                "github.copilot.enable" = {
                  "*" = true;
                  markdown = true;
                  plaintext = false;
                  scminput = false;
                };
                "json.schemaDownload.trustedDomains" = {
                  "https://biomejs.dev" = true;
                  "https://developer.microsoft.com/json-schemas/" = true;
                  "https://json-schema.org/" = true;
                  "https://json.schemastore.org/" = true;
                  "https://raw.githubusercontent.com/devcontainers/spec/" = true;
                  "https://raw.githubusercontent.com/microsoft/vscode/" = true;
                  "https://schemastore.azurewebsites.net/" = true;
                  "https://ui.shadcn.com" = true;
                  "https://www.schemastore.org/" = true;
                };
                "jupyter.askForKernelRestart" = false;
                "latex-workshop.view.pdf.color.dark.backgroundColor" = "#2d2d2d";
                "latex-workshop.view.pdf.color.dark.pageBorderColor" = "#2d2d2d";
                "latex-workshop.view.pdf.color.dark.pageColorsBackground" = "#1e1e1e";
                "latex-workshop.view.pdf.color.dark.pageColorsForeground" = "#e0e0e0";
                "markdown-mermaid.darkModeTheme" = "dark";
                "markdown-mermaid.lightModeTheme" = "default";
                "markdownlint.lintWorkspaceGlobs" = [
                  "**/*.{md,mkd,mdwn,mdown,markdown,markdn,mdtxt,mdtext,workbook}"
                  "!**/*.code-search"
                  "!**/bower_components"
                  "!**/node_modules"
                  "!**/.git"
                  "!**/vendor"
                  "!**/.agents"
                ];
                "material-icon-theme.hidesExplorerArrows" = true;
                "mermaid.vscode.dark_theme" = "redux-dark-color";
                "mermaid.vscode.light_theme" = "redux-color";
                "nix.enableLanguageServer" = true;
                "nix.serverPath" = "nixd";
                "nix.serverSettings" = {
                  nixd = {
                    formatting = {
                      command = [ "nixfmt" ];
                    };
                  };
                };
                "notebook.formatOnSave.enabled" = true;
                "preview.mermaid.enableTelemetry" = false;
                "preview.mermaid.showFeaturePopups" = false;
                "python.experiments.enabled" = false;
                "python.terminal.activateEnvironment" = false;
                "ruff.format.preview" = true;
                "ruff.lint.preview" = true;
                "telemetry.editStats.enabled" = false;
                "telemetry.feedback.enabled" = false;
                "telemetry.telemetryLevel" = "off";
                "terminal.integrated.commandsToSkipShell" = [
                  "workbench.action.chat.openInEditor"
                  "workbench.action.moveEditorToAboveGroup"
                  "workbench.action.moveEditorToBelowGroup"
                  "workbench.action.moveEditorToLeftGroup"
                  "workbench.action.moveEditorToNextGroup"
                  "workbench.action.moveEditorToPreviousGroup"
                  "workbench.action.moveEditorToRightGroup"
                  "workbench.action.nextEditor"
                  "workbench.action.previousEditor"
                  "workbench.action.toggleMaximizedAuxiliaryBar"
                  "workbench.scm.history.focus"
                ];
                "terminal.integrated.defaultLocation" = "editor";
                "terminal.integrated.enableMultiLinePasteWarning" = "never";
                "terminal.integrated.initialHint" = false;
                "update.showReleaseNotes" = false;
                "window.commandCenter" = false;
                "window.menuBarVisibility" = "hidden";
                "window.title" = "\${rootNameShort}";
                "workbench.activityBar.location" = "hidden";
                "workbench.browser.openLocalhostLinks" = true;
                "workbench.browser.searchEngine" = "duckduckgo";
                "workbench.editor.empty.hint" = "hidden";
                "workbench.editor.tabActionLocation" = "left";
                "workbench.editor.useModal" = "off";
                "workbench.experimental.modernUI" = false;
                "workbench.iconTheme" = "material-icon-theme";
                "workbench.layoutControl.enabled" = false;
                "workbench.productIconTheme" = "material-product-icons";
                "workbench.startupEditor" = "none";
                "workbench.tips.enabled" = false;
                "zenMode.showTabs" = "none";
              };
            };
          };
        };
      };

    nixos.default =
      {
        config,
        lib,
        ...
      }:
      let
        normalUsers = builtins.attrNames (lib.filterAttrs (_: user: user.isNormalUser) config.users.users);
      in
      {
        config = lib.mkIf config.features.vscode.enable {
          features.gnome-keyring.enable = lib.mkDefault true;
          nixpkgs.overlays = [ inputs.nix-vscode-extensions.overlays.default ];

          preservation.preserveAt."/persist".users = lib.genAttrs normalUsers (_: {
            directories = [
              ".config/Code/IndexedDB"
              ".config/Code/Local Storage"
              ".config/Code/Session Storage"
              ".config/Code/User/History"
              ".config/Code/User/globalStorage"
              ".config/Code/User/workspaceStorage"
              ".vscode-shared"
            ];
          });
        };

        options.features.vscode.enable = lib.mkOption {
          default = false;
          description = "Enable Visual Studio Code.";
          type = lib.types.bool;
        };
      };
  };
}
