local function enable_tp()
    vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
end
return {
    {
    "folke/tokyonight.nvim",
    config = function()
	vim.cmd.colorscheme "tokyonight"
	enable_tp()
    end
  },
  {
      "nvim-lualine/lualine.nvim",
      dependencies = {
	  "nvim-tree/nvim-web-devicons"
      },
      opts = {
	  theme = "tokyonight"
      },
  }
}
