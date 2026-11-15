return {
    "stevearc/conform.nvim",
    opts = {
        formatters = {
            palantir = {
                command = "palantir-java-format",
                args = { "-", "--palantir" },
                stdin = true
            },
            prettierd = {
                env = {
                    PRETTIERD_DEFAULT_CONFIG = vim.fn.expand("~/.config/prettier/.prettierrc.json")
                }
            }
        },
        formatters_by_ft = {
            java = { "palantir" },
            graphql = { "prettierd" }
        },
    }
}
