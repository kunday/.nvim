local local_checkout = vim.fn.expand("~/avante.nvim")
local use_local_checkout = vim.env.NVIM_USE_LOCAL_AVANTE == "1"
  and (vim.uv or vim.loop).fs_stat(local_checkout) ~= nil

return {
  {
    "yetone/avante.nvim",
    name = "avante.nvim",
    dir = use_local_checkout and local_checkout or nil,
    build = vim.fn.has("win32") ~= 0
        and "powershell -ExecutionPolicy Bypass -File Build.ps1 -BuildFromSource false"
      or "make",
    event = "VeryLazy",
    version = false,
    opts = {
      instructions_file = "avante.md",
    },
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      {
        "HakonHarnes/img-clip.nvim",
        event = "VeryLazy",
        opts = {
          default = {
            embed_image_as_base64 = false,
            prompt_for_file_name = false,
            drag_and_drop = {
              insert_mode = true,
            },
            use_absolute_path = true,
          },
        },
      },
      {
        "MeanderingProgrammer/render-markdown.nvim",
        opts = {
          file_types = { "markdown", "Avante" },
        },
        ft = { "markdown", "Avante" },
      },
    },
  },
}
