{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.programs.gui.discord;
in {
  options.programs.gui.discord = {
    enable = mkEnableOption "Whether or not to enable discord with vencord.";
  };

  config = mkIf cfg.enable {
    # TODO: add theme & config file with home.file or xdg.configFile
    home.packages = with pkgs; [ vesktop ];

    xdg.configFile."vesktop/settings/settings.json" = {
      # See there file replacment issues: https://github.com/nix-community/home-manager/issues/4199
      # force = true;
      source = ./vencord_settings.json;
    };
  };
}
