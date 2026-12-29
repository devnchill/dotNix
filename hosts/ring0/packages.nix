{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    awww
    baobab
    bibata-cursors
    bruno
    btop
    burpsuite
    cliphist
    curl
    delta
    fastfetch
    fd
    ffuf
    file
    fzf
    gh
    git-lfs
    hashcat
    httpx
    jq
    kitty
    lsof
    ncdu
    nmap
    nuclei
    opencode
    openssl
    pavucontrol
    python3
    python3Packages.requests
    ripgrep
    rofi
    sddm-astronaut
    socat
    sqlmap
    subfinder
    tshark
    unzip
    wget
    wl-clipboard
    zathura
    (brave.override {
      commandLineArgs = "--ozone-platform=wayland";
    })
  ];
}
