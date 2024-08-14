{
  lib,
  config,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.roles.audio;
in {
  options.roles.audio = {
    enable = mkEnableOption "Enable audio configuration & tools";
  };

  config = mkIf cfg.enable {
    services.custom.easyeffects.enable = true;
  
    home.packages = with pkgs; [
      helvum
      pavucontrol
      pulsemixer
    ];
  };
}
