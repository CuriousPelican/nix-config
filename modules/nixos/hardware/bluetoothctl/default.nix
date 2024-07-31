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
    enable = mkEnableOption "Enable bluetooth service and packages.";
  };

  config = mkIf cfg.enable {
    services.blueman.enable = true;
    # see also mpris-proxy in home manager for media player controls
    hardware = {
      bluetooth = {
        enable = true;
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

