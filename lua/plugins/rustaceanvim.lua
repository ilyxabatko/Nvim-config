return {
  {
    "mrcjkb/rustaceanvim",
    version = "^6",
    ft = { "rust" },
    config = function()
      -- Capabilities from nvim-cmp (so RA knows we support snippet/completion features)
      local caps = (function()
        local ok, cmp_lsp = pcall(require, "cmp-nvim-lsp")
        if ok then return cmp_lsp.default_capabilities() end
        return vim.lsp.protocol.make_client_capabilities()
      end)()

      vim.g.rustaceanvim = {
        server = {
          cmd = { "rust-analyzer" },
          capabilities = caps,
          default_settings = {
            ["rust-analyzer"] = {
              cargo = {
                allFeatures = true,
                loadOutDirsFromCheck = true,
                buildScripts = { enable = true },
              },
              check = { command = "clippy" },
              diagnostics = { enable = true },
              procMacro = { enable = true },
              files = {
                excludeDirs = {
                  ".direnv", ".git", ".github", ".gitlab",
                  "bin", "node_modules", "target", "venv", ".venv",
                },
              },
            },
          },
        },
      }

      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(ev)
          local client = vim.lsp.get_client_by_id(ev.data.client_id)
          if not client or client.name ~= "rust_analyzer" then return end

          if vim.lsp.inlay_hint then
            pcall(vim.lsp.inlay_hint.enable, true, { bufnr = ev.buf })
          end

          local map = function(lhs, rhs, desc)
            vim.keymap.set("n", lhs, rhs, { buffer = ev.buf, silent = true, desc = desc })
          end
          map("<leader>rr", function() vim.cmd.RustLsp("runnables") end, "Rust runnables")
          map("<leader>re", function() vim.cmd.RustLsp("explainError") end, "Rust explain error")
          map("<leader>rm", function() vim.cmd.RustLsp("expandMacro") end, "Rust expand macro")
          map("<leader>rd", function() vim.cmd.RustLsp("debuggables") end, "Rust debuggables")
        end,
      })
    end,
  },
}
