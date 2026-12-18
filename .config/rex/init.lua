-- Local copy of the rex-navigator.nvim companion that also forwards
-- Ctrl-h/j/k/l to programs such as fzf. See navigator.lua for the list.
local ok, err = pcall(function()
  dofile(os.getenv('HOME') .. '/.config/rex/navigator.lua').setup()
end)

if not ok then
  rex.log('warn', 'rex navigator not loaded: ' .. tostring(err))
end
