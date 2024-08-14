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
      # TODO: move here config from fedora
      settings = {
        cpu_load_change = true;
      };
    };
  };
}
