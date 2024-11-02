{ config, lib, pkgs, modulesPath, ... }:

{
  fileSystems."/" =
    { device = "/dev/disk/by-uuid/18b7ed21-73be-4680-b729-09fc7b7ec7f1";
      fsType = "ext4";
    };

  boot.initrd.luks.devices."luks-a0386b81-57f4-465f-b47e-143a6cdbab8a".device = "/dev/disk/by-uuid/a0386b81-57f4-465f-b47e-143a6cdbab8a";

  fileSystems."/boot" =
    { device = "/dev/disk/by-uuid/ADBE-8FB2";
      fsType = "vfat";
      options = [ "fmask=0022" "dmask=0022" ];
    };

  swapDevices =
    [ { device = "/dev/disk/by-uuid/9aeb68b4-76f2-402d-8104-a1c2c4306d24"; }
    ];

  boot.initrd.luks.devices."luks-6d356a98-eabf-436c-bb03-b77b087a3c73".device = "/dev/disk/by-uuid/6d356a98-eabf-436c-bb03-b77b087a3c73";
}
