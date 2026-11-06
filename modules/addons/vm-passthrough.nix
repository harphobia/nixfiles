{ self, inputs, ... }: {
    flake.nixosModules.vm-passthrough = { ... }: {
        specialisation.vfio.configuration = {
            system.nixos.tags = [ "VM-PCI-Passthrough" ];

            boot.kernelParams = [
                "intel_iommu=on"
                "iommu=pt"
                "vfio-pci.ids=10de:25a0,10de:2291"
            ];

            boot.initrd.kernelModules = [
                "vfio_pci"
                "vfio"
                "vfio_iommu_type1"
            ];
        };
    };
}
