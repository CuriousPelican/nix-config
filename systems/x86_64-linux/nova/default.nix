{
  pkgs,
  lib,
  ...
}: {
  imports = [
    ./hardware-configuration.nix
    ./manual-disks.nix # muttually exclusive with disks.nix
    # ./disks.nix
  ];

  hardware.battery.enable = true;
  hardware.gpu = {
    enable = true;
    amd_opencl = true; # needed for davinci
  };

  roles = {
    gaming.enable = true;

    desktop = {
      enable = true;
      gnome.enable = true;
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

