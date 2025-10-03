{ pkgs, inputs, ...}: {
  imports = [ inputs.nixvim.homeManagerModules.nixvim ];
  programs.nixvim = {
    config = {
      
      enable = true;

      

      opts = {
        number = true;
        relativenumber = true;
        shiftwidth = 2;
      };
      globals.mapleader = " ";

      colorschemes.catppuccin.enable = true;

      highlight = {
        Comment.fg = "#ff00ff";
        Comment.bg = "#000000";
        Comment.underline = true;
        Comment.bold = true;
      };
    
      plugins = {
	noice.enable = true;
        telescope.enable = true;
	telescope.extensions.file-browser.enable = true;
        oil.enable = true;
        treesitter.enable = true;
        luasnip.enable = true;
        bufferline.enable = true;
        web-devicons.enable = true;
	alpha.enable = true;
	alpha.theme = "dashboard";
	colorizer.enable = true;
	comment.enable = true;
	aerial.enable = true;
	lualine.enable = true;
	lualine.luaConfig.post = ''disabled_filetypes = { statusline = { "alpha" } }'';
	blink-cmp.enable = true;
	neo-tree.enable = true;
	#obsidian.enable = true;
	render-markdown.enable = true;
	yanky.enable = true;
	yazi.enable = true;
	indent-blankline.enable = true;
	neocord.enable = true;
	nvim-autopairs.enable = true;
      };

      plugins.lsp = {
        enable = true;

        servers = {
          ts_ls.enable = true;
	  hls.enable = true;

          lua_ls = {
            enable = true;
            settings.telemetry.enable = false;
          };
          rust_analyzer = {
            enable = true;
            installCargo = true;
	    installRustc = true;
          };
        };
      };

      extraPlugins = with pkgs.vimPlugins; [
        {
          plugin = comment-nvim;
          config = "lua require(\"Comment\").setup()";
        }
      ];

      extraConfigLua = builtins.readFile ./config.lua;

      keymaps = [
        {
          action = "<cmd>Telescope live_grep<CR>";
          key = "<leader>f";
        }
	{
	  action = "<cmd>Neotree toggle<CR>";
	  key = "<leader>e";
	}
      ];
    };
  };
}
