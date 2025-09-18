return {
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      local lualine = require("lualine")

      -- Compact progress component (position + percent)
      local function progress()
        local cur = vim.fn.line(".")
        local total = vim.fn.line("$")
        if total == 0 then return "0%" end
        return string.format("%d%%%% %d/%d", math.floor(cur * 100 / total), cur, total)
      end

      lualine.setup({
        options = {
          theme                = "auto",
          globalstatus         = true, -- lualine's own switch; pairs with laststatus=3
          icons_enabled        = true,
          component_separators = { left = "", right = "" },
          section_separators   = { left = "", right = "" },
          disabled_filetypes   = { statusline = { "alpha", "dashboard" } },
        },
        sections = {
          lualine_a = {
            { "branch", icon = "" },
          },
          lualine_b = {
            { "mode", fmt = function(str) return ("-- " .. str .. " --") end },
          },
          lualine_c = {
            {
              "diagnostics",
              sources          = { "nvim_diagnostic" }, -- built-in diagnostic source
              sections         = { "error", "warn" },   -- show only errors & warnings
              symbols          = { error = " ", warn = " " },
              colored          = true,
              update_in_insert = false,
              always_visible   = true,
              cond             = function() return vim.bo.filetype ~= "markdown" end,
            },
            {
              "filename",
              file_status = true,
              path = 1
            },
          },
          lualine_x = {
            {
              "diff",
              colored = true,
              symbols = { added = " ", modified = " ", removed = " " },
            },
            "fileformat",
            "filetype",
          },
          lualine_y = { "location" },
          lualine_z = { progress },
        },
        inactive_sections = {
          lualine_a = {},
          lualine_b = {},
          lualine_c = { "filename" },
          lualine_x = { "location" },
          lualine_y = {},
          lualine_z = {},
        },
        extensions = {}, -- I don't use nvim-tree
      })
    end,
  },
}
