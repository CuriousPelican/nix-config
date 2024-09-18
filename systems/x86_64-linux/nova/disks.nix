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

{
  disko.devices = {
    disk = {
      nvme0n1 = {
        type = "disk";
        device = "/dev/nvme0n1";
        content = {
          type = "gpt";
          partitions = {
            ESP = {
              label = "boot";
              name = "ESP";
              size = "512M";
              type = "EF00";
              content = {
                type = "filesystem";
                format = "vfat";
                mountpoint = "/boot";
                mountOptions = [
                  "defaults"
                ];
              };
            };
            luks = {
              end = "100%";
              label = "luks";
              content = {
                type = "luks";
                name = "cryptroot";
                # disable settings.keyFile if you want to use interactive password entry
                #passwordFile = "/tmp/secret.key"; # Interactive
                settings = {
                  allowDiscards = true;
                  keyFile = "/tmp/secret.key";
                };
                content = {
                  type = "btrfs";
                  extraArgs = ["-L" "nixos" "-f"]; # label nixos & force
                  subvolumes = {
                    "/root" = {
                      mountpoint = "/";
                      mountOptions = ["compress=zstd" "noatime"];
                    };
                    "/swap" = {
                      mountpoint = "/swap";
                      swap.swapfile.size = "64G";
                    };
                  };
                };
              };
            };
            # swap = {
            #   size = "100%";
            #   content = {
            #     type = "swap";
            #     randomEncryption = true;
            #     resumeDevice = true; # resume from hiberation from this device
            #   };
            # };
          };
        };
      };
    };
  };
}
