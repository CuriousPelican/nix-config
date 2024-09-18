{
  lib,
  config,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.roles.engineering;
in {
  options.roles.engineering = {
    enable = mkEnableOption "Enable engineering configuration";
  };

  config = mkIf cfg.enable {

    home.packages = with pkgs; [
      quartus-prime-lite
      # ciscoPacketTracer8 # hope not having to use that, annoying as F, need to dl & prefetch
      # easier to use bottles ...
    ];
  };
}
