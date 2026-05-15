local root = vim.fn.getcwd()

local function read(path)
  local file = assert(io.open(root .. "/" .. path, "r"))
  local contents = file:read("*a")
  file:close()
  return contents
end

local function assert_contains(contents, needle, message)
  assert(contents:find(needle, 1, true), message)
end

local function assert_not_contains(contents, needle, message)
  assert(not contents:find(needle, 1, true), message)
end

local avante = read("lua/plugins/avante.lua")
assert_contains(avante, '"yetone/avante.nvim"', "avante should have a remote repo fallback")
assert_not_contains(avante, 'dir = vim.fn.expand("~/avante.nvim")', "avante should not require a home-local checkout")
assert_contains(avante, "NVIM_USE_LOCAL_AVANTE", "local avante checkout should be an explicit opt-in")

local lazy_config = read("lua/config/lazy.lua")
assert_contains(lazy_config, 'require("plugins.avante")[1]', "Lazy should include avante directly")

local readme = read("README.md")
assert_contains(readme, "git clone", "README should explain how to clone this config")
assert_contains(readme, "lazy-lock.json", "README should explain why the lockfile is tracked")
assert_contains(readme, "git remote add origin", "README should explain how to attach a remote")
assert_contains(readme, "NVIM_USE_LOCAL_AVANTE", "README should document the local avante opt-in")

local gitignore = read(".gitignore")
assert_not_contains(gitignore, "lazy-lock.json", "lazy-lock.json should remain tracked for reproducible installs")
assert_contains(gitignore, ".DS_Store", ".gitignore should ignore macOS metadata")
assert_contains(gitignore, ".serena/", ".gitignore should ignore machine-local workspace metadata")
