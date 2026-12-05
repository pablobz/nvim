return {
  "MeanderingProgrammer/render-markdown.nvim",
  dependencies = {
    "nvim-treesitter/nvim-treesitter",
  },
  ft = { "markdown" },

  config = function()
    vim.api.nvim_set_hl(0, "WriterComment", {
      fg = "#d4a373",
      italic = true,
    })

    require("render-markdown").setup({
      heading = { signs = { '󰼏 ', '󰎨 ' } },
      heading = { icons = false },
      heading = { width = 'block' },
      heading = { position = 'inline' },

      render_modes = true,

      html = {
        comment = {
          enabled = false,
          conceal = false,
          text = function(ctx)
            local note = ctx.text
              :gsub("^<!%-%-", "")
              :gsub("%-%->$", "")

            return " ◈ " .. vim.trim(note) .. " "
          end,
          highlight = "WriterComment",
        },
      },

      callout = {
        idea = {
          raw = "[!IDEA]",
          rendered = "◆ Idea",
          highlight = "RenderMarkdownSuccess",
        },
        research = {
          raw = "[!RESEARCH]",
          rendered = "◆ Investigación",
          highlight = "RenderMarkdownHint",
        },
        revision = {
          raw = "[!REVISION]",
          rendered = "◆ Revisar",
          highlight = "RenderMarkdownWarn",
        },
      },
    })
  end,
}
