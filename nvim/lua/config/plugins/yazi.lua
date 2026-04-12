return {
  {
    "mikavilpas/yazi.nvim",
    keys = {
      { "<leader>y", "<cmd>Yazi<cr>", desc = "Open yazi (cwd)" },
      { "<leader>Y", "<cmd>Yazi toggle<cr>", desc = "Resume yazi" },
    },
    opts = {
      open_for_directories = true,
      keymaps = {
        show_help = "<f1>",
      },
      floating_window_scaling_factor = 0.9,
      yazi_floating_window_winblend = 0,
    },
  },
}
