# GNOME README: https://github.com/NixOS/nixpkgs/blob/7feaafb5f1dea9eb74186d8c40c2f6c095904429/nixos/modules/services/x11/desktop-managers/gnome.md
{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.roles.desktop.addons.gnome;
in {
  options.roles.desktop.addons.gnome = with types; {
    enable = mkEnableOption "Enable or disable the gnome DE.";
  };

  config = mkIf cfg.enable {
    roles.desktop.addons.nautilus.enable = true;

    environment.sessionVariables = {
      # Hint Electron apps to use wayland
      NIXOS_OZONE_WL = "1";
      # for firefox to run on wayland
      "MOZ_ENABLE_WAYLAND" = "1";
    };

    services = {
      xserver = {
        enable = true;
        displayManager.gdm.enable = true;
        desktopManager.gnome.enable = true;
      };
      gnome = {
        core-os-services.enable = true; # default, dconf, bluetooth, udisk2, ...
        core-shell.enable = true; # default, gvfs, ...
        core-utilities.enable = true; # default, gnome softwares (enables gnome-software if flatpak enabled)
      };
    };

    environment.gnome.excludePackages = with pkgs; [
      gnome-tour # tuto
      geary # email reader
      gnome-calendar
      gnome-user-docs # help
      gnome-contacts
      gnome-music

      # already as separate home packages
      gnome-characters
      baobab
      gnome-text-editor
      loupe
      gnome-disk-utility
    ];

    services.xserver.excludePackages = [ pkgs.xterm ];

    services.udev.packages = with pkgs; [gnome-settings-daemon];
  };
}

