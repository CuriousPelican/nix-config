{
  lib,
  config,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.roles.office;
in {
  options.roles.office = {
    enable = mkEnableOption "Enable office configuration";
  };

  config = mkIf cfg.enable {
    programs.gui.libreoffice.enable = true;
    
    programs.thunderbird.enable = true;

    home.packages = with pkgs; [
      gnome-text-editor
      onlyoffice
      switcheroo # ImageMagick dependency fixed
    ];
  };
}
