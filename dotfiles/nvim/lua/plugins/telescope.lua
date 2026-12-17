local function project_root()
  local path = vim.api.nvim_buf_get_name(0)
  if vim.bo.buftype ~= "" or path == "" then
    return vim.fs.root(vim.fn.getcwd(), ".git") or vim.fn.getcwd()
  end
  return vim.fs.root(0, ".git") or vim.fs.dirname(path)
end

return {
  {
    "nvim-telescope/telescope-ui-select.nvim",
  },
  {
    "nvim-telescope/telescope.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      { "nvim-telescope/telescope-fzf-native.nvim", build = "make" }
    },
    branch = "master",
    keys = {
      {
        "<leader>ff", function()
          require("telescope.builtin").find_files({
            cwd = project_root(),
            hidden = true,
          })
        end, desc = "Find files",
      },
      {
        "<leader>fa", function() 
          require("telescope.builtin").find_files({
            cwd = project_root(),
            hidden = true,
            no_ignore = true,
            find_command = {
              "rg", "--files", "--hidden", "--no-ignore",
              "--glob", "!.git/**",
            },
          })
        end, desc = "Find all files"
      },
      {
        "<leader>fg", function()
          require("telescope.builtin").live_grep({
            cwd = project_root(),
            additional_args = {
              "--hidden", "--no-ignore",
              "--glob", "!.git/**",
            },
          }) 
        end, desc = "Live grep project contents",
      },
      {
        "<leader>fG", function()
          require("telescope.builtin").live_grep({
            cwd = project_root(),
            additional_args = {
              "--hidden", "--no-ignore",
              "--glob", "!.git/**",
            },
          })
        end, desc = "Live grep all project contents"
      }
    },
    config = function()
      local telescope = require("telescope")
      telescope.setup({
        pickers = {
          find_files = {
            hidden = true,
            follow = true,
            -- force telescope to use ripgrep
            find_command = {
              "rg",
              "--files",
              "--hidden",
              "--follow",
              "--glob", "!.git",
              "--glob", "!Library",
              "--glob", "!.cache",
              "--glob", "!.local",
              "--glob", "!.npm",
              "--glob", "!.cargo",
              "--glob", "!node_modules",
            },
          }
        },
        extensions = {
          ["ui-select"] = {
            require("telescope.themes").get_dropdown({}),
          },
        },
      })
      telescope.load_extension("ui-select")
      telescope.load_extension("fzf")
    end,
  },
}
