---- MISC ----

-- enable system clipboard for vscode neovim extension ----
if vim.g.vscode then
    vim.opt.clipboard:append("unnamedplus")
end

-- enable markdown-specific settings for markdown buffers
vim.api.nvim_create_autocmd("FileType", {
    pattern = "markdown",
    callback = function()
        vim.opt_local.wrap = true
        vim.opt_local.spell = true
        vim.opt_local.conceallevel = 2
    end,
})




---- VIM CONFIG ----
vim.opt.number = true                   -- enable line numbers
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4                  -- tab width = 4 spaces
vim.opt.softtabstop = 4
vim.opt.cindent = false                 -- enhanced indentation for C/C++
vim.opt.autoindent = true               -- automatic indentation
vim.opt.smartindent = true              -- better automatic indentation
vim.opt.clipboard:append("unnamedplus") -- system clipboard functionality
vim.opt.textwidth = 0                   -- textwidth=0 disables maximum line length
vim.opt.wrapmargin = 0                  -- number of characters from the right until wrap occurs
vim.opt.wrap = false                    -- disable word wrap
vim.opt.linebreak = true                -- wrap at last fittable word rather than the very last character
vim.opt.termguicolors = true            -- enable true color terminal
vim.opt.showmode = false                -- disable showing the current mode at the bottom of the screen
vim.opt.fillchars = {eob = " "}         -- disable the '~' characters used to fill empty buffers
vim.opt.shortmess = "I"                 -- disable intro message with nvim version and command suggestions

vim.o.background = "dark"               -- set color theme (dark)

vim.opt.expandtab = false

-- Better Indenting
vim.keymap.set("v", "<", "<gv")
vim.keymap.set("v", ">", ">gv")

---- LAZY.NVIM CONFIG ----

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

-- Make sure to setup `mapleader` and `maplocalleader` before
-- loading lazy.nvim so that mappings are correct.
-- This is also a good place to setup other settings (vim.opt)
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"


-- Setup lazy.nvim
require("lazy").setup({
    spec = {
	---- ADD PLUGINS HERE ----

	-- https://github.com/ellisonleao/gruvbox.nvim	
	{
	    "ellisonleao/gruvbox.nvim", 
	    priority = 1000, 
	    config = function()
		require("gruvbox").setup({
		    terminal_colors = true, -- add neovim terminal colors
		    undercurl = true,
		    underline = true,
		    bold = false,
		    italic = {
		      strings = false,
		      emphasis = true,
		      comments = true,
		      operators = false,
		      folds = true,
		    },
		    strikethrough = true,
		    invert_selection = false,
		    invert_signs = false,
		    invert_tabline = false,
		    invert_intend_guides = false,
		    inverse = true, -- invert background for search, diffs, statuslines and errors
		    contrast = "", -- can be "hard", "soft" or empty string
		    palette_overrides = {},
		    overrides = {},
		    dim_inactive = false,
		    transparent_mode = false,
		})
		vim.cmd("colorscheme gruvbox")
	    end,
	    opts = ...
	},


	-- https://github.com/nvim-lualine/lualine.nvim
	{
	    'nvim-lualine/lualine.nvim',
	    dependencies = { 'nvim-tree/nvim-web-devicons' },
	    config = function()
		require('lualine').setup({
		    options = {
			section_separators = { left = '', right = ''},
			component_separators = { left = '|', right = '|'},
			theme = "jellybeans",
		    }
		}) 
	    end
	},

	-- https://github.com/ibhagwan/fzf-lua
	-- :FzfLua - better telescope alternative
	{
	    "ibhagwan/fzf-lua",
	    -- optional for icon support
	    dependencies = { "nvim-tree/nvim-web-devicons" },
	    config = function()
	        -- calling `setup` is optional for customization
	        require("fzf-lua").setup()
	    end
	},
	
	-- https://github.com/williamboman/mason.nvim
	-- lsp package manager
	{
	    "williamboman/mason.nvim",
	    config = function()
		require("mason").setup()
	    end,
	},

--	-- https://github.com/ms-jpq/coq_nvim
--	-- autocompletion and snippets
--	{
--	    "neovim/nvim-lspconfig", -- REQUIRED: for native Neovim LSP integration
--	    lazy = false, -- REQUIRED: tell lazy.nvim to start this plugin at startup
--	    dependencies = {
--	        -- main autocompletion plugin
--	        { "ms-jpq/coq_nvim", branch = "coq" },
--
--	        -- 9000+ Snippets
--	        { "ms-jpq/coq.artifacts", branch = "artifacts" },
--
--	        -- lua & third party sources -- See https://github.com/ms-jpq/coq.thirdparty
--	        -- Need to **configure separately**
--	        { 'ms-jpq/coq.thirdparty', branch = "3p" }
--	        -- - shell repl
--	        -- - nvim lua api
--	        -- - scientific calculator
--	        -- - comment banner
--	        -- - etc
--	    },
--	    
--	    -- 🐓 Coq settings
--	    init = function()
--		vim.g.coq_settings = {
--		    auto_start = 'shut-up', -- automatically start COQ without intro text (equivalent to true | 'shut-up')
--
--		    display = {
--			preview = {
--			    border = "shadow", -- a less intrusive preview border style
--			},
--		    },
--
--		    keymap = {
--			recommended = false,
--		    },
--
--		    completion = {
--			always = true,
--		    },
--		}
--	    end,
--
--	    -- 🐓 Coq keybindings
--	    config = function()
--
--		-- Esc -> exit to normal
--		vim.api.nvim_set_keymap('i', '<Esc>', [[pumvisible() ? "\<C-e><Esc>" : "\<Esc>"]], { expr = true, silent = true })
--
--		-- Ctrl+c -> cancel input and go back to normal
--		vim.api.nvim_set_keymap('i', '<C-c>', [[pumvisible() ? "\<C-e><C-c>" : "\<C-c>"]], { expr = true, silent = true })
--
--		-- Backspace -> normal backspace 
--		vim.api.nvim_set_keymap('i', '<BS>', [[pumvisible() ? "\<C-e><BS>" : "\<BS>"]], { expr = true, silent = true })
--		
--		-- Tab -> confirm current selection
--		vim.api.nvim_set_keymap(
--		  "i",
--		  "<Tab>",
--		  [[pumvisible() ? (complete_info().selected == -1 ? "\<C-e><CR>" : "\<C-y>") : "\<Tab>"]],
--		  { expr = true, silent = true }
--		)
--
--		-- Ctrl+n -> go to next suggestion
--		vim.api.nvim_set_keymap('i', '<C-n>', [[pumvisible() ? "\<C-n>" : "\<Tab>"]], { expr = true, silent = true })
--
--		-- Ctrl+p -> go to previous suggestion
--		vim.api.nvim_set_keymap('i', '<C-p>', [[pumvisible() ? "\<C-p>" : "\<BS>"]], { expr = true, silent = true })
--
--	     end,
--	},
	

	-- https://github.com/nvim-neo-tree/neo-tree.nvim
	-- file tree thingy
	{
	    "nvim-neo-tree/neo-tree.nvim",
	    branch = "v3.x",
	    dependencies = {
	        "nvim-lua/plenary.nvim",
	        "nvim-tree/nvim-web-devicons", -- not strictly required, but recommended
	        "MunifTanjim/nui.nvim",
	        "3rd/image.nvim", -- Optional; image support in preview window: See `# Preview Mode` for more information
	    }
	},

	-- https://github.com/altermo/ultimate-autopair.nvim
	{
	    'altermo/ultimate-autopair.nvim',
	    event={'InsertEnter','CmdlineEnter'},
	    branch='v0.6', --recommended as each new version will have breaking changes
	    opts={
		--Config goes here
	    },
	},

	-- https://github.com/lukas-reineke/indent-blankline.nvim 
	-- indentation guides
	{
	    "lukas-reineke/indent-blankline.nvim",
	    main = "ibl",
	    ---@module "ibl"
	    ---@type ibl.config
	    opts = {
		indent = {
		    char = '▏',
		}
	    },
	},

	-- https://github.com/xiyaowong/transparent.nvim
	{
	    "xiyaowong/transparent.nvim"
	}
    },

    
---- Configure any other lazy.nvim settings here. See the documentation for more details. ----

    -- colorscheme that will be used when installing plugins.
    install = { colorscheme = { "gruvbox" } },

    -- automatically check for plugin updates
    checker = { enabled = false },
})

