return {
  {
    "folke/snacks.nvim",
    opts = {
      explorer = { enabled = true },
    },
  },

  {
    "vim-test/vim-test",
    cmd = { "TestFile", "TestNearest", "TestLast", "TestSuite" },
    dependencies = { "tpope/vim-dispatch" },
    init = function()
      vim.g["test#strategy"] = "dispatch"
      vim.g["test#ruby#rspec#executable"] = "bundle exec rspec"
    end,
  },

  {
    "tpope/vim-dispatch",
    cmd = { "Dispatch", "FocusDispatch", "Make", "Spawn", "Start" },
  },

  {
    "ntpeters/vim-better-whitespace",
    event = { "BufReadPost", "BufNewFile" },
    init = function()
      vim.g.better_whitespace_enabled = 1
      vim.g.strip_whitespace_on_save = 1
    end,
  },

  {
    "junegunn/vim-easy-align",
    keys = {
      { "ga", "<Plug>(EasyAlign)", mode = { "n", "x" }, desc = "Easy Align" },
    },
  },

  {
    "HiPhish/rainbow-delimiters.nvim",
    event = { "BufReadPost", "BufNewFile" },
  },

  {
    "davidoc/taskpaper.vim",
    ft = { "taskpaper" },
    init = function()
      vim.g.task_paper_follow_move = 0
    end,
  },

  {
    "mbbill/undotree",
    cmd = "UndotreeToggle",
    keys = {
      { "<localleader>u", "<cmd>UndotreeToggle<cr>", desc = "Toggle undo tree" },
    },
  },

  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      local skip = {
        ["erb-formatter"] = true,
        ["erb-lint"] = true,
      }

      opts.ensure_installed = vim.tbl_filter(function(tool)
        return not skip[tool]
      end, opts.ensure_installed or {})
    end,
  },
}
