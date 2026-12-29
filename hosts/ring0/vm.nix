_: {
  virtualisation.vmVariant = {
    virtualisation = {
      diskSize = 2048;
      diskImage = "/home/viena/vms/ring0.qcow2";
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
    };
  };
}
