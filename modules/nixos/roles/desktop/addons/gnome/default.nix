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
    
    environment.gnome.excludePackages = with pkgs.gnome; [
      pkgs.gnome-tour # tuto
      pkgs.geary # email reader
      # already as home packages
      pkgs.baobab
      pkgs.gnome-text-editor
      pkgs.loupe
      pkgs.gnome-disk-utility
    ];

    services.udev.packages = with pkgs; [gnome.gnome-settings-daemon];

    environment.systemPackages = with pkgs; [
      gnome-tweaks
      dconf-editor
    ];
  };
}

