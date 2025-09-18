return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      require 'nvim-treesitter.configs'.setup {
        ensure_installed = { "vimdoc", "query", "markdown_inline", "bash", "c", "cpp", "cmake", "css", "dockerfile", "go", "gomod",
          "gowork", "html", "http", "javascript", "typescript", "json", "lua", "make", "markdown", "python", "regex",
          "rust", "toml", "vim", "yaml", "zig" },
        auto_install = true,
        highlight = {
          enable = true,
          disable = function(lang, buf)
            local max_filesize = 100 * 1024 -- 100 KB
            local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(buf))
            if ok and stats and stats.size > max_filesize then
              return true
            end
          end,
          additional_vim_regex_highlighting = false,
        },
      }
    end
  }
}
