return {
  -- ── Treesitter (parser installer) ──────────────────────────────────
  -- In Neovim 0.12+, highlighting and indentation are built-in.
  -- This plugin handles parser installation only.
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      require("nvim-treesitter").setup({})
    end,
  },

  -- ── Treesitter textobjects ─────────────────────────────────────────
  {
    "nvim-treesitter/nvim-treesitter-textobjects",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      require("nvim-treesitter-textobjects").setup({
        select = {
          lookahead = true,
        },
        move = {
          set_jumps = true,
        },
      })

      -- ── Select keymaps ───────────────────────────────────────────
      local select = require("nvim-treesitter-textobjects.select")
      vim.keymap.set({ "o", "x" }, "af", function() select.select_textobject("@function.outer") end, { desc = "Outer function" })
      vim.keymap.set({ "o", "x" }, "if", function() select.select_textobject("@function.inner") end, { desc = "Inner function" })
      vim.keymap.set({ "o", "x" }, "ac", function() select.select_textobject("@class.outer") end, { desc = "Outer class" })
      vim.keymap.set({ "o", "x" }, "ic", function() select.select_textobject("@class.inner") end, { desc = "Inner class" })
      vim.keymap.set({ "o", "x" }, "ia", function() select.select_textobject("@parameter.inner") end, { desc = "Inner parameter" })

      -- ── Move keymaps ─────────────────────────────────────────────
      local move = require("nvim-treesitter-textobjects.move")
      vim.keymap.set("n", "]f", function() move.goto_next_start("@function.outer") end, { desc = "Next function start" })
      vim.keymap.set("n", "]c", function() move.goto_next_start("@class.outer") end, { desc = "Next class start" })
      vim.keymap.set("n", "[f", function() move.goto_previous_start("@function.outer") end, { desc = "Prev function start" })
      vim.keymap.set("n", "[c", function() move.goto_previous_start("@class.outer") end, { desc = "Prev class start" })
      vim.keymap.set("n", "]F", function() move.goto_next_end("@function.outer") end, { desc = "Next function end" })
      vim.keymap.set("n", "]C", function() move.goto_next_end("@class.outer") end, { desc = "Next class end" })
      vim.keymap.set("n", "[F", function() move.goto_previous_end("@function.outer") end, { desc = "Prev function end" })
      vim.keymap.set("n", "[C", function() move.goto_previous_end("@class.outer") end, { desc = "Prev class end" })
    end,
  },
}
