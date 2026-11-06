{ self, inputs, ... }: {
    flake.nixosModules.vm = { pkgs, ... }: {
        programs.virt-manager.enable = true;
        virtualisation.libvirtd = {
            enable = true;
            qemu = {
                vhostUserPackages = with pkgs; [ virtiofsd virtio-win ];
                runAsRoot = true;
                swtpm.enable = true;
            };
        };

        virtualisation.spiceUSBRedirection.enable = true;
        environment.systemPackages = with pkgs; [
            virt-viewer
            spice-gtk
            virtio-win
        ];

        boot.kernelParams = [ "intel_iommu=on" ];
    };
}
