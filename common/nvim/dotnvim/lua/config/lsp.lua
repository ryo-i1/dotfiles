--------------------------------------------------
-- LSP
--------------------------------------------------

local M = {}

M.servers = {
  "bashls",
  "clangd",
  "lua_ls",
  "pyright",
}

local server_configs = {
  lua_ls = {
    settings = {
      Lua = {
        diagnostics = {
          globals = { "vim" },
        },
      },
    },
  },
}

local function setup_servers()
  local capabilities = require("cmp_nvim_lsp").default_capabilities()

  for _, server in ipairs(M.servers) do
    local config = vim.tbl_deep_extend("force", {
      capabilities = capabilities,
    }, server_configs[server] or {})

    vim.lsp.config(server, config)
  end
end

local function setup_keymaps(ev)
  local opts = { buffer = ev.buf, silent = true }

  vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
  vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
  vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)

  vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
  vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)

  vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, opts)
end

function M.setup()
  setup_servers()

  vim.api.nvim_create_autocmd("LspAttach", {
    callback = setup_keymaps,
  })
end

return M
