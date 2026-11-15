return {
    "neovim/nvim-lspconfig",
    priority = 1000,
    lazy = false,
    dependencies = { "mason-org/mason.nvim", "saghen/blink.cmp" },
    config = function ()
        vim.lsp.config("lua_ls", {
            settings = {
                Lua = {
                    runtime = { version = "LuaJIT" },
                    diagnostics = { globals = { "vim" } },
                    workspace = {
                        library = vim.api.nvim_get_runtime_file("", true),
                        checkThirdParty = false
                    },
                    telemetry = { enable = false },
                    hint = { enable = true },
                    completion = { callSnippet = "Replace" },
                }
            }
        })

        vim.lsp.config("jsonls", {
            settings = {
                json = {
                    schemas = require("schemastore").json.schemas(),
                    validate = { enable = true }
                }
            }
        })


        vim.lsp.config("yamlls", {
            settings = {
                yaml = {
                    schemas = {
                        ["https://json.schemastore.org/github-workflow.json"] = "/.github/workflows/*",
                        ["https://raw.githubusercontent.com/compose-spec/compose-spec/master/schema/compose-spec.json"] = { "docker-compose*.yml", "compose*.yml" },
                        ["https://json.schemastore.org/kustomization.json"] = "kustomization.yaml",
                    },
                    validate = true,
                    completion = true,
                    hover = true
                }
            }
        })

        vim.lsp.config("eslint", {
            -- cmd_env = { ESLINT_FLAGS = "unstable_native_nodejs_ts_config" },
            filetypes = { "javascript", "typescript", "javascriptreact", "typescriptreact", "astro" }
        })

        vim.lsp.config("ts_ls", {
            init_options = {
                preferences = {
                    maximumHoverLength = 100000
                }
            }
        })

        vim.lsp.config("postgres_lsp", {
            root_markers = { "postgres-language-server.jsonc", ".git" },
            workspace_required = false,
        })

        vim.lsp.enable({
            "lua_ls", "jsonls", "ts_ls", "yamlls",
            "lemminx", "pyright", "ruff", "html",
            "cssls", "astro", "prismals", "eslint", "tailwindcss",
            "postgres_lsp", "graphql"
        })

        vim.keymap.set("n", "<leader>lf", function() vim.lsp.buf.format() end)
    end
}
