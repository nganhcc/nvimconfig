return {
  "nvim-tree/nvim-tree.lua",
  config = function()
    local nvimtree = require("nvim-tree")

    -- recommended settings from nvim-tree documentation
    vim.g.loaded_netrw = 1
    vim.g.loaded_netrwPlugin = 1

    nvimtree.setup({
      view = {
        width = 50,
        relativenumber = true,
      },
      -- change folder arrow icons
      renderer = {
        indent_markers = {
          enable = true,
        },
        icons = {
          show={
            file=false,
            folder=false,
            folder_arrow=true,
            git=false,
          },
          glyphs = {
            folder = {
              arrow_closed = "+", -- arrow when folder is closed
              arrow_open = "-", -- arrow when folder is open
            },
          },
        },
      },
      -- disable window_picker for
      -- explorer to work well with
      -- window splits
      actions = {
        open_file = {
          window_picker = {
            enable = false,
          },
        },
      },
      filters = {
        custom = { ".DS_Store" },
      },
      git = {
        ignore = false,
      },
    })

    -- set keymaps
    local keymap = vim.keymap -- for conciseness

    keymap.set("n", "<leader>ee", "<cmd>NvimTreeToggle<CR>", { desc = "Toggle file explorer" }) -- toggle file explorer
    keymap.set("n", "<leader>ef", "<cmd>NvimTreeFindFileToggle<CR>", { desc = "Toggle file explorer on current file" }) -- toggle file explorer on current file
    keymap.set("n", "<leader>ec", "<cmd>NvimTreeCollapse<CR>", { desc = "Collapse file explorer" }) -- collapse file explorer
    keymap.set("n", "<leader>er", "<cmd>NvimTreeRefresh<CR>", { desc = "Refresh file explorer" }) -- refresh file explorer

    -- customize colors
    vim.api.nvim_set_hl(0, "NvimTreeFolderName", { fg = "#FFD700" })        -- yellow folders
    vim.api.nvim_set_hl(0, "NvimTreeOpenedFolderName", { fg = "#00FFFF" })  -- cyan opened folder
    vim.api.nvim_set_hl(0, "NvimTreeFileName", { fg = "#FF69B4" })          -- pink files
    vim.api.nvim_set_hl(0, "NvimTreeIndentMarker", { fg = "#AAAAAA" })      -- indent markers

  end,
}
