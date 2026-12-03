   {
     den.aspects.system.libvirt.nixos = {
       virtualisation.libvirtd = {
         enable = true;
         qemu.swtpm.enable = true;   # TPM, optional
       };
       programs.virt-manager.enable = true;
     };
   }
