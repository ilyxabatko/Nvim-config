return {
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      {
        "folke/lazydev.nvim",
        ft = "lua", -- only load on lua files
        opts = {
          library = {
            { path = "${3rd}/luv/library", words = { "vim%.uv" } },
          },
        },
      },
    },
    config = function()
      local caps = require("cmp_nvim_lsp").default_capabilities()

      require 'lspconfig'.lua_ls.setup {
        cmd = { "/opt/lua-language-server/bin/lua-language-server" },
        capabilities = caps,
      }

      require("lspconfig").clangd.setup {
        capabilities = caps,
        cmd = {
          "clangd",
          "--background-index",
          "--clang-tidy",      -- inline diagnostics from clang-tidy if available
          "--completion-style=detailed",
          "--header-insertion=iwyu", -- smart include insertion
          "--function-arg-placeholders",
          "--fallback-style=LLVM", -- formatting style if no .clang-format
        },
        init_options = {
          clangdFileStatus = true, -- :LspInfo shows per-file status
        },
      }

      vim.diagnostic.config({
        virtual_text = true,
        signs = true,
        underline = true,
        update_in_insert = false,
        severity_sort = true,
      })

      vim.api.nvim_create_autocmd('LspAttach', {
        callback = function(args)
          local client = vim.lsp.get_client_by_id(args.data.client_id)
          if not client then return end

          -- Built-in completion (also used by nvim-cmp under the hood)
          vim.bo[args.buf].omnifunc = "v:lua.vim.lsp.omnifunc"

          ---@diagnostic disable-next-line: missing-parameter, param-type-mismatch
          if client:supports_method("textDocument/formatting") then
            vim.api.nvim_create_autocmd("BufWritePre", {
              buffer = args.buf,
              callback = function()
                vim.lsp.buf.format({ bufnr = args.buf, id = client.id })
              end,
            })
          end

          local o = { buffer = args.buf, silent = true }
          vim.keymap.set("n", "K", vim.lsp.buf.hover, o)
          vim.keymap.set("n", "gd", vim.lsp.buf.definition, o)
          vim.keymap.set("n", "gr", vim.lsp.buf.references, o)
          vim.keymap.set("n", "gi", vim.lsp.buf.implementation, o)
          vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, o)
          vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, o)
          vim.keymap.set("n", "<leader>lq", function()
            vim.diagnostic.setqflist(); vim.cmd("copen")
          end, o)

          local ok, tb = pcall(require, "telescope.builtin")
          if ok then
            vim.keymap.set("n", "<leader>ld", tb.diagnostics, o)                               -- workspace
            vim.keymap.set("n", "<leader>lD", function() tb.diagnostics({ bufnr = 0 }) end, o) -- buffer
          end

          if vim.lsp.inlay_hint then
            pcall(vim.lsp.inlay_hint.enable, true, { bufnr = args.buf })
          end
        end,
      })
    end,
  }
}
