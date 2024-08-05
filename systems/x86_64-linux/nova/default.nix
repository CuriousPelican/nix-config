{
  pkgs,
  lib,
  ...
}: {
  imports = [
    ./hardware-configuration.nix
    # ./disks.nix
  ];
  
  # TODO: remove when using home manager
  users.users.curious.packages = with pkgs; [
    firefox
  ];
  
  hardware.battery.enable = true;
  hardware.batteryconservation.enable = true;
  
  roles = {
    gaming.enable = true;
    desktop = {
      enable = true;
      addons = {
        gnome.enable = true;
      };
    };
  };

  networking.hostName = "nova";

  boot = {
    # supportedFilesystems = lib.mkForce ["btrfs"];
    kernelPackages = pkgs.linuxPackages_latest;
  };

  system.stateVersion = "23.11";
}

