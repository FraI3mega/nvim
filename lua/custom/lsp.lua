vim.lsp.codelens.enable(true)
vim.lsp.inlay_hint.enable()

vim.lsp.config("*", {
  capabilities = require("blink.cmp").get_lsp_capabilities(),
  before_init = function(_, config)
    local codesettings = require("codesettings")
    codesettings.with_local_settings(config.name, config)
  end,
})

local hostname = vim.uv.os_gethostname()
vim.lsp.config("nixd", {
  cmd = { "nixd" },
  settings = {
    nixd = {
      nixpkgs = {
        expr = "import <nixpkgs> { }",
      },
      formatting = {
        command = { "nixfmt" },
      },
      options = {
        nixos = {
          expr = string.format(
            '(builtins.getFlake "/home/franek/NixOS-Dotfiles").nixosConfigurations.%s.options',
            hostname
          ),
        },
        home_manager = {
          expr = string.format(
            '(builtins.getFlake "/home/franek/NixOS-Dotfiles").nixosConfigurations.%s.options.home-manager.users.type.getSubOptions []',
            hostname
          ),
        },
      },
    },
  },
})

vim.lsp.enable("nixd")

vim.lsp.enable("lua_ls")
-- vim.lsp.enable("rust_analyzer")
vim.lsp.enable("clangd")
vim.lsp.enable("jsonls")
vim.lsp.enable("marksman")
vim.lsp.enable("luau_lsp")

vim.lsp.config("harper_ls", {
  settings = {
    ["harper-ls"] = {
      userDictPath = "~/.dict.txt",
      linters = { SentenceCapitalization = false },
      isolateEnglish = true,
    },
  },
})
vim.lsp.enable("harper_ls")

--Enable (broadcasting) snippet capability for completion
local capabilities = vim.lsp.protocol.make_client_capabilities()
capabilities.textDocument.completion.completionItem.snippetSupport = true

vim.lsp.config("html", {
  capabilities = capabilities,
  settings = {
    html = {
      format = {
        insertSpaces = true, -- Force using spaces
        tabSize = 2, -- Change to 4 if you prefer
      },
    },
  },
})

vim.lsp.config("cssls", {
  capabilities = capabilities,
})

vim.lsp.enable("html")
vim.lsp.enable("cssls")
vim.lsp.config(
  "emmet-language-server",
  vim.tbl_deep_extend("force", vim.lsp.config["emmet_language_server"], {
    init_options = {
      showAbbreviationSuggestions = true,
      showExpandedAbbreviation = "always",
      showSuggestionsAsSnippets = true,
    },
    on_attach = function(client)
      local cp = client.server_capabilities.completionProvider
      if cp then
        cp.triggerCharacters = cp.triggerCharacters or {}
        if not vim.tbl_contains(cp.triggerCharacters, ":") then
          table.insert(cp.triggerCharacters, ":")
        end
      end
    end,
  })
)
vim.lsp.enable("emmet-language-server")
vim.lsp.enable("vtsls")

vim.lsp.enable("slang_server")
vim.lsp.config("tinymist", {
  init_options = {
    preview = {
      background = { enabled = true },
    },
  },
  settings = {
    syntaxOnly = "onPowerSaving", -- or "enable"
  },
})

vim.lsp.enable("tinymist")
