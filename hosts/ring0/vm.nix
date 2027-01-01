_: {
  virtualisation.vmVariant = {
    services = {
      openssh = {
        enable = true;
        openFirewall = true;
        settings.PermitRootLogin = "no";
      };
      qemuGuest.enable = true;
      spice-vdagentd.enable = true;
    };

    virtualisation = {
      diskSize = 3096;
      memorySize = 4096;
      cores = 4;
      writableStoreUseTmpfs = false;
      forwardPorts = [
        {
          from = "host";
          host.port = 2222;
          guest.port = 22;
        }
      ];
      qemu = {
        options = [
          "-device virtio-vga-gl"
          "-display spice-app,gl=on"
        ];
      };
    };
  };
}
