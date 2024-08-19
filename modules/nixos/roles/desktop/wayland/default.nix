{
  lib,
  config,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.roles.desktop.wayland;
in {
  options.roles.desktop.wayland = {
    enable = mkEnableOption "Enable desktop configuration.";
  };

  config = mkIf cfg.enable {
    environment.sessionVariables = {
      # Hint Electron apps to use wayland
      NIXOS_OZONE_WL = "1";
      # for firefox to run on wayland
      "MOZ_ENABLE_WAYLAND" = "1";
    };
  };
}

