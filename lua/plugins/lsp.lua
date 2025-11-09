return {
  "neovim/nvim-lspconfig",
  dependencies = {
    "williamboman/mason.nvim",
    "williamboman/mason-lspconfig.nvim",
    'hrsh7th/cmp-nvim-lsp',
    'hrsh7th/cmp-buffer',
    'hrsh7th/cmp-path',
    'hrsh7th/cmp-cmdline',
    'hrsh7th/nvim-cmp',
    'L3MON4D3/LuaSnip',
    'saadparwaiz1/cmp_luasnip',
    "Exafunction/codeium.nvim",
    "nvim-lua/plenary.nvim",
  },
  config = function()
    require("mason").setup()
    require("mason-lspconfig").setup({
      ensure_installed = {
        "pyright",
        "lua_ls",
      },
      handlers = {
        function(server)
          require("lspconfig")[server].setup({})
        end
      }
    })
    require("codeium").setup({})
    local cmp = require'cmp'
    local cmp_select = {behavior=cmp.SelectBehavior.Select}
    cmp.setup({
      snippet = {
        expand = function(args)
          require('luasnip').lsp_expand(args.body)
        end,
      },
      window = {
        completion = cmp.config.window.bordered(),
        documentation = cmp.config.window.bordered(),
      },
      mapping = cmp.mapping.preset.insert({
        ['<Tab>'] = cmp.mapping.select_next_item(cmp_select),
        ['<Enter>'] = cmp.mapping.confirm({ select = true }),
      }),
      sources = {
        { name = 'nvim_lsp' },
        { name = 'luasnip' },
        { name = 'buffer' },
        { name = "codeium" },
      }
    })
    vim.diagnostic.config({
      update_in_insert = true,
      float = {
        focusable =false,
        style="minimal",
        border="rounded",
        source="always",
        header="",
        prefix="",
      }
    })
  end
}
