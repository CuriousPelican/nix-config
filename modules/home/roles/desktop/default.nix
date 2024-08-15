{
  pkgs,
  config,
  lib,
  ...
}:
with lib; let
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
    
    programs = {
      anytype.enable = true,
      bitwarden.enable = true;
      browsers = {
        firefox.enable = true;
        brave.enable = true;
      };
    };
    
    services.custom.kdeconnect.enable = true;
  };
}
