-- jdtls kommt von Homebrew (`brew install jdtls`), nicht von Mason.
-- Grund: Mason's Registry zeigt auf einen gelöschten Eclipse-Snapshot (404),
-- dadurch gab es bei jedem nvim-Start eine Fehlermeldung.
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        jdtls = { mason = false },
      },
    },
  },
  {
    "mfussenegger/nvim-jdtls",
    opts = function(_, opts)
      -- ohne den Lombok-Agent aus dem Mason-Ordner (existiert nicht)
      opts.cmd = { vim.fn.exepath("jdtls") }
    end,
  },
}
