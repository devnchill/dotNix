{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    awww
    baobab
    bibata-cursors
    bruno
    btop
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
    ncdu
    opencode
    pavucontrol
    ripgrep
    rofi
    unzip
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
