{ pkgs, inputs, ... }:
{
  environment.systemPackages = with pkgs; [
    inputs.metrolist.packages.${pkgs.stdenv.hostPlatform.system}.default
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
    grim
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
    satty
    sddm-astronaut
    slurp
    swaylock
    swaynotificationcenter
    tor-browser
    unzip
    vesktop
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
