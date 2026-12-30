{ pkgs, inputs, ... }:
{
  environment.systemPackages = with pkgs; [
    inputs.metrolist.packages.${pkgs.stdenv.hostPlatform.system}.default
    ffmpeg-full
    google-chrome
    libreoffice
    davinci-resolve
    awww
    baobab
    bibata-cursors
    brightnessctl
    bruno
    btop
    cheese
    cliphist
    cloc
    curl
    delta
    fastfetch
    fd
    file
    fzf
    gh
    git-lfs
    jq
    kitty
    lsof
    man-pages
    man-pages-posix
    mpv
    ncdu
    opencode
    pavucontrol
    proton-vpn
    qbittorrent
    ripgrep
    rofi
    sddm-astronaut
    swaylock
    swaynotificationcenter
    tor-browser
    unzip
    vesktop
    virt-viewer
    wget
    wl-clipboard
    xwayland-satellite
    zathura
    (brave.override {
      commandLineArgs = [
        "--enable-features=TouchpadOverscrollHistoryNavigation --ozone-platform=wayland %U"
      ];
    })
  ];
}
