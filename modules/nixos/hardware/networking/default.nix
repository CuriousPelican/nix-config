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
    # kdeconnect / gsconnect
    networking.firewall = {
      allowedTCPPortRanges = [ { from = 1714; to = 1764;} ];
      allowedUDPPortRanges = [ { from = 1714; to = 1764;} ];
    };

    networking.networkmanager.enable = true;
  };
}
