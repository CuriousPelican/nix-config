{
  pkgs,
  config,
  lib,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.roles.desktop;
in {
  options.roles.desktop = {
    enable = mkEnableOption "Enable desktop suite";
  };

  config = mkIf cfg.enable {
    roles = {
      common.enable = true;

      audio.enable = true;
      development.enable = true;
      hardware.enable = true;
      monitoring.enable = true;
      networking.enable = true;
      office.enable = true;
      video.enable = true;
    };

    programs.gui = {
      anytype.enable = true;
      browsers = {
        firefox.enable = true;
        brave.enable = true;
      };
    };

    # home.packages = with pkgs; [
    #   bitwarden-desktop
    # ];

    system.xdg.enable = true;
  };
}
