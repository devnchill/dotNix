{
  lib,
  pkgs,
  hostname,
  ...
}:
{
  imports = [
    ./vm.nix
    ./users
    ./packages.nix
    ./programs.nix
    ./toggles.nix
  ];

  boot = {
    tmp.cleanOnBoot = true;
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };
  };

  networking.hostName = hostname;

  time.timeZone = "Asia/Kolkata";

  nixpkgs.config.allowUnfree = true;

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";
  };

  documentation.dev.enable = false;

  services = {
    tlp.enable = lib.mkForce false;
    upower.enable = lib.mkForce false;
    gvfs.enable = lib.mkForce false;
    tumbler.enable = lib.mkForce false;
    blueman.enable = lib.mkForce false;
  };

  hardware = {
    bluetooth.enable = lib.mkForce false;
    graphics = {
      enable32Bit = lib.mkForce false;
      extraPackages = lib.mkForce [ ];
    };
  };

  xdg.portal = {
    extraPortals = lib.mkForce [ pkgs.xdg-desktop-portal-gtk ];
    configPackages = lib.mkForce [ ];
  };

  system.stateVersion = "25.11";
}
