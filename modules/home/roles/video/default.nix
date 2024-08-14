{
  lib,
  config,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.roles.video;
in {
  options.roles.video = {
    enable = mkEnableOption "Enable video (players, ...) configuration";
  };

  config = mkIf cfg.enable {
    home.packages = with pkgs; [
      loupe
      vlc
    ];
  };
}
