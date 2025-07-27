{
  options,
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.hardware.bluetoothctl;
in {
  options.hardware.bluetoothctl = {
    enable = mkEnableOption "Enable bluetooth service.";
    blueman = mkEnableOption "Enable bluetooth managment service blueman.";
  };

  config = mkIf cfg.enable {
    services.blueman.enable = cfg.blueman;
    # see also mpris-proxy in home manager for media player controls
    hardware = {
      bluetooth = {
        enable = true;
        powerOnBoot = false;
        # all options: https://github.com/bluez/bluez/blob/master/src/main.conf
        settings = {
          General = {
            Experimental = true;
          };
        };
      };
    };
  };
}

