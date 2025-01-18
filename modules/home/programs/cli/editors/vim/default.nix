{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.programs.cli.editors.vim;
in {
  options.programs.cli.editors.vim = {
    enable = mkEnableOption "Whether or not to enable vim & use it as default editor.";
  };

  config = mkIf cfg.enable {
    programs.vim = {
      enable = true;
      defaultEditor = true;
    };
    stylix.targets.vim.enable = false;

    # home.packages = with pkgs; [
    #   vim
    # ];
  };
}
