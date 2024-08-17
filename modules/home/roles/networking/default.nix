{
  lib,
  config,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.roles.networking;
in {
  options.roles.netwworking = {
    enable = mkEnableOption "Enable networking configuration";
  };

  config = mkIf cfg.enable { 
    home.packages = with pkgs; [
      termshark
      traceroute
      trayscale
      wireshark
    ];
  };
}
