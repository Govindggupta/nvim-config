-- Animated scope bar between code blocks (same implementation as the
-- LazyVim/Snacks config): the bar grows outwards from the cursor whenever the
-- current scope changes. Snacks also renders the indent guides, so this
-- replaces indent-blankline.nvim (see indent-blankline.lua).
return {
  "folke/snacks.nvim",
  lazy = false,
  priority = 1000,
  opts = {
    indent = {
      enabled = true,
      indent = {
        char = "│",
      },
      scope = {
        enabled = true,
        char = "│",
        underline = false,
      },
      animate = {
        enabled = true,
        style = "out",
        easing = "linear",
        duration = { step = 20, total = 500 },
      },
    },
    scroll = {
      enabled = false,
    },
  },
}
