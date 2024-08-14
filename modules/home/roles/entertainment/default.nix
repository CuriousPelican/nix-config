{
  lib,
  config,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.roles.entertainment;
in {
  options.roles.entertainment = {
    enable = mkEnableOption "Enable entertainment configuration";
  };

  config = mkIf cfg.enable {
    home.packages = with pkgs; [
      jellyfin
    ];
  };
}
