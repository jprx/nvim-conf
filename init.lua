-- source all vim options first, as this defines the leader
-- need to define the leader before loading lazy
require("vim-opts")

-- Bootstrap lazy.nvim (the package manager)
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

-- you can directly specify your python interpreter like this:
-- vim.g.python3_host_prog = '/opt/homebrew/bin/python3'

require("lazy").setup("plugins")


-- disable the vim splash screen when opening for the first time
vim.cmd("set shortmess+=I")

vim.filetype.add({
  extension = {
    cc = "cpp",
  }
})
