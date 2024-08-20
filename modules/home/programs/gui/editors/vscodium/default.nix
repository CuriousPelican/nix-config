{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.programs.gui.editors.vscodium;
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
        # arrterian.nix-env-selector
        bbenoist.nix
        # catppuccin.catppuccin-vsc
        christian-kohler.path-intellisense
        esbenp.prettier-vscode
        formulahendry.auto-close-tag
        formulahendry.auto-rename-tag
        foxundermoon.shell-format
        # mkhl.direnv
        ms-python.debugpy
        ms-python.python
        ms-python.vscode-pylance
        ms-toolsai.jupyter
        # See if installed
        #ms-toolsai.vscode-jupyter-cell-tags
        #ms-toolsai.vscode-jupyter-slideshow
        #ms-toolsai.jupyter-renderers
        #ms-toolsai.jupyter-keymap
        ms-vscode.cpptools
        ms-vsliveshare.vsliveshare
        redhat.vscode-yaml
        shardulm94.trailing-spaces
        vscode-icons-team.vscode-icons
        yzhang.markdown-all-in-one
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
        "[shellscript]" = {
          "editor.defaultFormatter" = "foxundermoon.shell-format";
        };

        # Git settings
        "git.autofetch" = true;
        "git.confirmSync" = false;

        # Editor
        "editor.bracketPairColorization.enabled" = true;
        "editor.formatOnPaste" = true;
        "editor.formatOnSave" = true;
        "editor.formatOnType" = false;
        "editor.insertSpaces" = true;
        "editor.tabSize" = 2;

        # Disable welcom page
        "workbench.startupEditor" = "None";

        # Terminal
        "terminal.integrated.cursorBlinking" = true;
        "terminal.integrated.defaultProfile.linux" = config.system.xdg.shell;
      };
    };
  };
}
