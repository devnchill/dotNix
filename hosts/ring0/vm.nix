_: {
  virtualisation.vmVariant = {
    services.openssh = {
      enable = true;
      openFirewall = true;
      settings.PermitRootLogin = "no";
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
      qemu.options = [
        "-audiodev pipewire,id=audio0"
        "-device ich9-intel-hda"
        "-device hda-duplex,audiodev=audio0"
      ];
    };
  };
}
