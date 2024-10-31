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
              end = "-200G"; #100%
              label = "luks";
              content = {
                type = "luks";
                name = "cryptroot";
                # interactive password entry (used only once to encrypt 1st time) - need to test
                passwordFile = "/tmp/secret.key"; # Interactive
                settings.allowDiscards = true;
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
                      swap.swapfile.size = "8G";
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
