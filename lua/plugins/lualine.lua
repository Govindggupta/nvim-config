return {
  {
    "nvim-lualine/lualine.nvim",
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
    opts = {
      options = {
        theme = function()
          local theme = require("lualine.utils.loader").load_theme("auto")
          for _, mode in pairs(theme) do
            for _, section in ipairs({ "b", "c" }) do
              if mode[section] then
                mode[section].bg = "None"
              end
            end
          end
          return theme
        end,
        globalstatus = true,
        component_separators = "",
        section_separators = "",
      },

      sections = {
        lualine_a = { "mode" },
        lualine_b = { "branch", "diff" },
        lualine_c = {
          {
            "filename",
            path = 1,
          },
        },
        lualine_x = {
          "diagnostics",
        },
        lualine_y = { "progress" },
        lualine_z = { "location" },
      },
    },
  },
}
