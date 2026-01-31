{ pkgs, lib, unstable, ...}:

{
  vim = {
    theme = {
      enable = true;
      name = "gruvbox";
      style = "dark";
    };

    # Debugger Support - simplified or removed
    debugger.nvim-dap.enable = true;

    git.vim-fugitive.enable = true;
    git.gitsigns.enable = true;

    statusline.lualine.enable = true;
    telescope.enable = true;
    autocomplete.nvim-cmp.enable = true;

    languages = {
      enableTreesitter = true;

      nix.enable = true;
      rust = {
        enable = true;
        format.enable = true;
      };
      html.enable = true;
    };
  };
}
