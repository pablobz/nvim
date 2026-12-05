return {
    "kylechui/nvim-surround",
    version = "^3.0.0", -- Use for stability; omit to use `main` branch for the latest features
    event = "VeryLazy",
    config = function()
        require("nvim-surround").setup({
          surrounds = {
            ["!"] = {
              add = function()
                return { { "<!-- " }, { " -->" } }
              end,
            },
            ["["] = {
              add = function()
                return { "[[", "]]" }
              end,
              find = "%[%[.-%]%]",
              delete = "^(%[%[)().-(%]%])()$",
            },
            ["="] = {
              add = function()
                return { "==", "==" }
              end,
              find = "%[%[.-%]%]",
              delete = "^(%[%[)().-(%]%])()$",
            },

          },
        })
    end
}
