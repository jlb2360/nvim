return {
        {
        "nvim-treesitter/nvim-treesitter",
        build = ":TSUpdate",
        config = function()


            if  vim.fn.has("win32") == 1 then
                require("nvim-treesitter.install").compilers = { "zig" }
            end

            require("nvim-treesitter.configs").setup({
                ensure_installed = { "lua", "vim", "vimdoc", "c", "python" },

                sync_install = false,

                auto_install = true,

                highlight = { enable = true },
                indent = { enable = true },
            })

            local treesitter_parser_config = require("nvim-treesitter.parsers").get_parser_configs()
            treesitter_parser_config.templ = {
                install_info = {
                    url = "https://github.com/vrischmann/tree-sitter-templ.git",
                    files = {"src/parser.c", "src/scanner.c"},
                    branch = "master",
                },
            }

            vim.treesitter.language.register("templ", "templ")
        end,
    },

}
