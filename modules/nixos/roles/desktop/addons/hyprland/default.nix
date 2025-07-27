{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.roles.desktop.addons.hyprland;
in {
  options.roles.desktop.addons.hyprland = with types; {
    enable = mkEnableOption "Enable or disable the hyprland window manager.";
  };

  config = mkIf cfg.enable {
    environment.sessionVariables = {
      # Hint Electron apps to use wayland
      NIXOS_OZONE_WL = "1";
      # for firefox to run on wayland
      "MOZ_ENABLE_WAYLAND" = "1";
    };

    programs.hyprland = {
      enable = true;
      xwayland.enable = true;
      withUWSM = false;
    };

    roles.desktop.addons.greetd.enable = true;
    roles.desktop.addons.xdg-portal.enable = true;
  };
}
