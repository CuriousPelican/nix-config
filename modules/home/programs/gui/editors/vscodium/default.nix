{
  config,
  lib,
  pkgs,
  inputs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.programs.gui.editors.vscodium;
  secretspath = builtins.toString inputs.mysecrets;
in
{
  options.programs.gui.editors.vscodium = {
    enable = mkEnableOption "Whether or not to enable vscode.";
    declarativeConfig = mkEnableOption "Whether or not to enable vscode config.";
  };

  config = mkIf cfg.enable {
    programs.vscode = {
      enable = true;
      package = pkgs.vscodium;

      extensions = with pkgs.vscode-extensions; [
        bbenoist.nix
        # catppuccin.catppuccin-vsc
        christian-kohler.path-intellisense
        esbenp.prettier-vscode
        formulahendry.auto-close-tag
        formulahendry.auto-rename-tag
        foxundermoon.shell-format
        mkhl.direnv
        ms-python.debugpy
        ms-python.pylint
        ms-python.python
        # ms-python.vscode-pylance # breaking python autocomplete for wathever reason
        ms-toolsai.jupyter
        ms-toolsai.jupyter-keymap
        ms-toolsai.jupyter-renderers
        ms-toolsai.vscode-jupyter-cell-tags
        ms-toolsai.vscode-jupyter-slideshow
        ms-vscode.cpptools
        ms-vsliveshare.vsliveshare
        redhat.vscode-yaml
        shardulm94.trailing-spaces
        vscode-icons-team.vscode-icons
        yzhang.markdown-all-in-one
        continue.continue
        wholroyd.jinja
      ];

      keybindings = [
        {
          key = "ctrl+tab";
          command = "workbench.action.nextEditor";
          when = "!activeEditorGroupEmpty";
        }
        {
          key = "ctrl+shift+tab";
          command = "workbench.action.previousEditor";
          when = "!activeEditorGroupEmpty";
        }
      ];

      userSettings = mkIf cfg.declarativeConfig {
        # Color theme
        #"workbench.colorTheme" = "Catppuccin Mocha";
        #"catppuccin.accentColor" = "peach";
        #"workbench.iconTheme" = "vscode-icons";

        # Formatters
        "editor.defaultFormatter" = "esbenp.prettier-vscode";
        "[shellscript]"."editor.defaultFormatter" = "foxundermoon.shell-format";
        "[gitignore]"."editor.defaultFormatter" = "foxundermoon.shell-format";
        #"[gitignore]"."editor.formatOnSave" = false;

        # Git settings
        "git.autofetch" = true;
        "git.confirmSync" = false;

        # Extensions
        "markdown.extension.preview.autoShowPreviewToSide" = false;

        # Editor
        "editor.bracketPairColorization.enabled" = true;
        "editor.formatOnPaste" = true;
        "editor.formatOnSave" = true;
        "editor.formatOnType" = false;
        "editor.insertSpaces" = true;
        "editor.tabSize" = 4;

        # Disable welcom page
        "workbench.startupEditor" = "None";

        # Terminal
        "terminal.integrated.cursorBlinking" = true;
        "terminal.integrated.defaultProfile.linux" = config.system.xdg.shell;
      };
    };

    home.file.".continue/config.json" = {
      source = secretspath + "/continue-config.json"; # path object, not str
    };
  };
}
