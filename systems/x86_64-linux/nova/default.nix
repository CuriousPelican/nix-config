{
  pkgs,
  lib,
  ...
}: {
  imports = [
    ./hardware-configuration.nix
    # ./disks.nix
  ];

  hardware.battery.enable = true;

  roles = {
    gaming.enable = true;

    desktop = {
      enable = true;
      gnome.enable = true;
      addons.thunar.enable = true;
    };
  };

  services.custom = {
    virtualisation.virtualbox.enable = true;
  };

  networking.hostName = "nova";

  boot = {
    # supportedFilesystems = lib.mkForce ["btrfs"];
    kernelPackages = pkgs.linuxPackages_latest;
  };

  system.stateVersion = "23.11";
}

