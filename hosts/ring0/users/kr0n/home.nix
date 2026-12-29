{
  sharedConfig,
  username,
  ...
}:
{
  imports = [
    ../../../../modules/home
  ];

  programs = {
    fish.enable = true;
    starship.enable = true;
    neovim.enable = true;
    tmux.enable = true;
    fzf.enable = true;
    zoxide.enable = true;
    direnv.enable = true;
  };

  home = {
    inherit username;
    homeDirectory = "/home/${username}";
    stateVersion = "25.11";

    file = {
      ".config/kitty".source = sharedConfig + "/kitty";
      ".config/niri".source = sharedConfig + "/niri";
      ".config/rofi".source = sharedConfig + "/rofi";
      ".config/waybar".source = sharedConfig + "/waybar";
      ".config/nvim".source = sharedConfig + "/nvim";
      ".config/fastfetch".source = sharedConfig + "/fastfetch";
    };
  };
}
