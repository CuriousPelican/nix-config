{
  options,
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.hardware.networking;
in {
  options.hardware.networking = {
    enable = mkEnableOption "Enable networkmanager.";
  };

  config = mkIf cfg.enable {
    networking.networkmanager.enable = true;
  };
}
