return {
  {
    "hmdfrds/focal.nvim",
    event = "VeryLazy",
    dependencies = {
      {
        "3rd/image.nvim",
        build = false,
        opts = {
          backend = "kitty",
          processor = "magick_cli",
        },
      },
    },
    opts = {
      enabled = true,
      backend = "image.nvim",
      border = "rounded",
      max_width = 120,
      max_height = 60,
      max_width_percent = 70,
      max_height_percent = 80,
      max_file_size_mb = 50,
      debounce_ms = 100,
    },
  },
  {
    "adriancmiranda/glimpse.nvim",
    event = "BufReadPre",
    opts = {
      strategy = "inline",
      auto_open = true,
      integrations = {
        telescope = {
          enable = true,
          pickers = {
            "find_files",
            "git_files",
          },
          image = true,
        },
      },
    },
  },
}
