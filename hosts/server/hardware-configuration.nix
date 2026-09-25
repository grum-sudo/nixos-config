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
    { device = "/dev/disk/by-uuid/e924a110-ac1d-428f-93f7-f0ad95a42089";
      fsType = "ext4";
    };

  fileSystems."/tmp" =
    { device = "/mnt/fast/tmp";
      fsType = "none";
      options = [ "bind" ];
    };

  fileSystems."/mnt/fast" = {
    device = "/dev/disk/by-uuid/535f7188-4569-4f6f-b94a-87c3c64ab6c2";
    fsType = "ext4"; 
  };

  fileSystems."/boot" =
    { device = "/dev/disk/by-uuid/64FD-76F5";
      fsType = "vfat";
      options = [ "fmask=0022" "dmask=0022" ];
    };

  swapDevices =
    [ { device = "/dev/disk/by-uuid/35001576-5bbf-4b28-b498-518ef57a24ad"; }
    ];

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
}
