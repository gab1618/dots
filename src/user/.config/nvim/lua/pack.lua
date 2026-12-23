local plugins = { "nvim.undotree", "nvim.difftool" }

for _, plugin in pairs(plugins) do
  vim.cmd.packadd(plugin)
end
