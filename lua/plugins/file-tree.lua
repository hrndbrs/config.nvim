return {
  {
    "nvim-tree/nvim-tree.lua",
    version = "*",
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
    lazy = false, -- NvimTree is often loaded on startup
    cmd = { "NvimTreeToggle", "NvimTreeOpen", "NvimTreeClose" },
    config = function()
      require("nvim-tree").setup({
        filters = {
          custom = {},
        },
        view = {
          width = 30,
        },
        renderer = {
          group_empty = true,
        },
        diagnostics = {
          enable = true,
          icons = {
            hint = "",
            info = "",
            warning = "",
            error = "X",
          },
        },
        update_focused_file = {
          enable = true,
          update_root = true,
        },
        git = {
          enable = true,
          ignore = false,
        },
        actions = {
          open_file = {
            quit_on_open = true,
          },
        },
      })
    end,
  },
}

