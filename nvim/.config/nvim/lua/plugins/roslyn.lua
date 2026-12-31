-- C# LSP: replace LazyVim's omnisharp (lang.dotnet extra) with Roslyn.
-- The dotnet extra is still used for csharpier, fantomas, netcoredbg, neotest and F#.
return {
  -- Turn off omnisharp so mason-lspconfig stops trying to install it.
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        omnisharp = { enabled = false },
      },
    },
  },

  {
    "mason-org/mason.nvim",
    opts = { ensure_installed = { "roslyn-language-server" } },
  },

  {
    "seblyng/roslyn.nvim",
    ft = { "cs", "razor" },
    opts = {},
  },
}
