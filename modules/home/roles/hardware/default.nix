{
  lib,
  config,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.roles.hardware;
in {
  options.roles.hardware = {
    enable = mkEnableOption "Enable hardware (disks, firmware,  configuration";
  };

  config = mkIf cfg.enable {
    home.packages = with pkgs; [
      baobab
      gnome-disk-utility
      gnome-firmware
      gparted
      ncdu
      rpi-imager
      wipe
    ];
  };
}
