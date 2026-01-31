{ pkgs, lib, ...}:

{
	vim = {
		theme = {
			enable = true;
			name = "gruvbox";
			style = "dark";
		};

		# Debugger Support
		debugger.nvim-dap = {
			enable = true;
			sources = {
				rust = true;
				node = true;
				};
			};

		git.vim-fugitive.enable = true;
		git.gitsigns.enable = true;

		# Format on save

		statusline.lualine.enable = true;
		telescope.enable = true;
		autocomplete.nvim-cmp.enable = true;

		languages = {
			enableLSP = true;
			enableTreesitter = true;

			nix.enable = true;
			ts.enable = true;
			rust = {
				enable = true;
				format.enable = true;
			};
			js = {
				enable = true;
				format.enable = true;
			};
			html.enable = true;

		};
	};
}

