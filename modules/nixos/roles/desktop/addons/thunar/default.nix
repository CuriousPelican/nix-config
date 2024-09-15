{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.roles.desktop.addons.thunar;
in {
  options.roles.desktop.addons.thunar = with types; {
    enable = mkEnableOption "Whether to enable the thunar (xfce file manager).";
  };

  config = mkIf cfg.enable {
    programs.thunar = {
      enable = true;
      plugins = with pkgs; [
        thunar-archive-plugin
        thunar-volman
      ];
    };

    programs.xfconf.enable = mkForce true; # needed if xfce not installed
    services.gvfs.enable = mkForce true; # also in gnome, Mount, trash, and other functionalities
    services.tumbler.enable = true; # Thumbnail support for images
    };
  };
}

