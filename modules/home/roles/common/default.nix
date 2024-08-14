{
  lib,
  pkgs,
  config,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.roles.common;
in {
  options.roles.common = {
    enable = mkEnableOption "Enable common configuration";
  };

  config = mkIf cfg.enable {
    programs.cli = {
      editors.vim.enable = true;
      emulators.kitty.enable = true;
      shells.fish.enable = true;
      
      tools = {
        bat.enable = true;
        comma.enable = true;
        eza.enable = true;
        fastfetch.enable = true;
        fzf.enable = true;
        git.enable = true;
        starship.enable = true;
        yazi.enable = true;
        zoxide.enable = true;
      };
    };
  
    security = {
      sops.enable = true;
      ssh.enable = true;
    };

    styles.stylix.enable = true;
    
    system = {
      nix.enable = true;
      substituters.enable = true;
      xdg.enable = true;
    };
  };
}
