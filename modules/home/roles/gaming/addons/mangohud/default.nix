{
  config,
  pkgs,
  lib,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.roles.gaming;
in {
  options.roles.gaming.addons.mangohud = with types; {
    enable = mkEnableOption "Whether or not to manage mangohud.";
  };

  config = mkIf cfg.enable {
    programs.mangohud = {
      enable = true;
      enableSessionWide = true;
      settings = {
        fps_limit = [120 90 60 0];
        toggle_fps_limit = "F3";
        position = "top-left";
        toggle_hud = "Shift_R+F12";
      };
    };
  };
}
