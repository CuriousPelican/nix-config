{
  options,
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.hardware.electronics;
in {
  options.hardware.electronics = with types; {
    enable = mkEnableOption "Enable electronic cards support (mostly permissions, dialout already in user).";
    adb = mkEnableOption "Enable adb support";
  };

  config = mkIf cfg.enable {
    # Quartus rules, explainations: https://www.rocketboards.org/foswiki/Documentation/UsingUSBBlasterUnderLinux
    services.udev.extraRules = ''
      SUBSYSTEMS=="usb", ATTRS{idVendor}=="09fb", ATTRS{idProduct}=="6001", MODE="0666"
      SUBSYSTEMS=="usb", ATTRS{idVendor}=="09fb", ATTRS{idProduct}=="6002", MODE="0666"
      SUBSYSTEMS=="usb", ATTRS{idVendor}=="09fb", ATTRS{idProduct}=="6003", MODE="0666"
      SUBSYSTEMS=="usb", ATTRS{idVendor}=="09fb", ATTRS{idProduct}=="6010", MODE="0666"
      SUBSYSTEMS=="usb", ATTRS{idVendor}=="09fb", ATTRS{idProduct}=="6810", MODE="0666"
    '';

    programs.adb.enable = cfg.adb;
    users.users.${config.user.name}.extraGroups = mkIf cfg.adb [ "adbusers" ];
  };
}
