{ pkgs, ... }:
{
  users.users.kr0n = {
    initialPassword = "password";
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "networkmanager"
    ];
    shell = pkgs.fish;
  };
}
