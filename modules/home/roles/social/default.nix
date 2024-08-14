{
  lib,
  config,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.roles.social;
in {
  options.roles.social = {
    enable = mkEnableOption "Enable social configuration";
  };

  config = mkIf cfg.enable {
    programs.gui.discord.enable = true;

    home.packages = with pkgs; [
      signal-desktop
    ];
  };
}
