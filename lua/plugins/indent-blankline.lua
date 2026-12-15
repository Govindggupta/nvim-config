-- indent-blankline.nvim cannot animate the scope bar (it has no animation
-- option), so it is replaced by snacks.nvim's indent module in
-- animated-indent-scope.lua, which draws both the indent guides and the
-- animated current-scope bar.
return {
  { "lukas-reineke/indent-blankline.nvim", enabled = false },
}
