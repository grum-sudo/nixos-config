{ config, lib, pkgs, modulesPath, ... }:

{
  imports =
    [ (modulesPath + "/profiles/qemu-guest.nix")
    ];

  boot.initrd.availableKernelModules = [ "ahci" "xhci_pci" "virtio_pci" "virtio_scsi" "sd_mod" ];
  boot.initrd.kernelModules = [ ];
  boot.kernelModules = [ "kvm-intel" ];
  boot.extraModulePackages = [ ];

  fileSystems."/" =
    { device = "/dev/disk/by-uuid/8c41dd65-876a-4a28-8a96-90c6e707e639";
      fsType = "ext4";
    };

   fileSystems."/mnt/media" =
    { device = "/dev/disk/by-uuid/1186cfc1-af0f-4029-86b9-a4be690634c7";
      fsType = "ext4";
    };

  fileSystems."/boot" =
    { device = "/dev/disk/by-uuid/9027-D8BD";
      fsType = "vfat";
      options = [ "fmask=0022" "dmask=0022" ];
    };

  swapDevices =
    [ { device = "/dev/disk/by-uuid/1527d5cc-f2ea-4978-8484-3732669a94d8"; }
    ];

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
}
