{ config, pkgs, unstable, ... }:

{
  home.username = "poopman";
  home.homeDirectory = "/home/poopman";
  home.stateVersion = "24.05";

  home.packages = with pkgs; [
    git
    kate
    rustc
    cargo
    rust-analyzer
    rustfmt
    clippy
    nodejs_20
    nodePackages.typescript  
    nodePackages.prettier
    gcc
    bluespec
    ripgrep
    fd
    bat
    unstable.neovim  # Install unstable neovim directly
  ];

  home.sessionVariables = {
    EDITOR = "nvim";
  };

  home.pointerCursor = {
    package = pkgs.catppuccin-cursors.mochaSapphire;
    name = "catppuccin-mocha-sapphire-cursors";
    size = 48;
    gtk.enable = true;
    x11.enable = true;
  };
  
  programs.bash.enable = true;
  programs.home-manager.enable = true;
}
