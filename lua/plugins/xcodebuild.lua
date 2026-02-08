return {
    {
        "wojciech-kulik/xcodebuild.nvim",
        lazy = false,
        -- Detects if it is an ios project
        init = function()
            local ios = require("config.ios_project")
            if ios.is_ios_project() then
                require("lazy").load({ plugins = { "xcodebuild.nvim" } })
            end
        end,
        -- Commands
        cmd = {
            "XcodebuildSetup",
            "XcodebuildBuild",
            "XcodebuildBuildRun",
            "XcodebuildTest",
            "XcodebuildPicker",
        },
        -- Languages
        ft = { "swift", "objc", "objcpp" },
        dependencies = {
            "folke/snacks.nvim",
            "MunifTanjim/nui.nvim",
            -- "nvim-neo-tree/neo-tree.nvim",
            "nvim-tree/nvim-tree.lua",
            "stevearc/oil.nvim",
            {
                "nvim-treesitter/nvim-treesitter",
                opts = { ensure_installed = { "swift" } },
            },
        },
        keys = {
            { "<leader>xb", "<cmd>XcodebuildBuild<cr>",    desc = "Xcode Build" },
            { "<leader>xr", "<cmd>XcodebuildBuildRun<cr>", desc = "Xcode Build & Run" },
            { "<leader>xt", "<cmd>XcodebuildTest<cr>",     desc = "Xcode Test" },
            { "<leader>xX", "<cmd>XcodebuildPicker<cr>",   desc = "Xcode Picker" },
        },
        config = function()
            require("xcodebuild").setup({
		formatter = "xcbeautify",
                integrations = {
                    pymobiledevice = {
                        enabled = true,
                    },
                    code_coverage = {
                        enabled = true,
                    },
                }
            })
        end,
    },
}
