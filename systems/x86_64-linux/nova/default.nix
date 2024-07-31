{
  pkgs,
  lib,
  ...
}: {
  imports = [
    ./hardware-configuration.nix
    # ./disks.nix
  ];
  
  users.users.curious.packages = with pkgs; [
    firefox
  ];
  
  roles = {
    # gaming.enable = true;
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

