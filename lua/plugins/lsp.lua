return {
    -- Mason-LSPConfig: tells Mason which servers to install and links them to lspconfig
    "mason-org/mason-lspconfig.nvim",
    opts = {
        ensure_installed = {
            "lua_ls", -- lua
            "rust_analyzer", -- rust
            "pyrefly", -- python
            "ts_ls", -- typescript
            "astro", -- astro
        },
    },
    dependencies = {
        { "mason-org/mason.nvim", opts = {} },
        "neovim/nvim-lspconfig",
    }
}
