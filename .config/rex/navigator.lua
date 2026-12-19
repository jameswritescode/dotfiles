-- Ctrl-h/j/k/l navigation between Rex panes and programs that use those keys.
--
-- Based on the companion in baggiponte/rex-navigator.nvim (rex/navigator.lua).
-- That version forwards the keys only to nvim. This version forwards them to
-- every program in `passthrough`, like the is_vim check in vim-tmux-navigator.
-- For example, Ctrl-j/k move the cursor in fzf and do not change the pane.

local TERMINAL = 'com.superlogical.terminal'

-- Program names (no path) that get the keys. nvim calls Rex at a window edge
-- through rex-navigator.nvim. A script that an interpreter runs goes by its
-- file name without the extension: `node /path/bin/mdb.js` is `mdb`.
local passthrough = { nvim = true, fzf = true, mdb = true }

-- Programs that run the script named in their arguments.
local interpreters = { node = true }

local function basename(path)
  return path:match('([^/]+)$')
end

local function script_name(path)
  local name = basename(path)
  return name and (name:match('^(.+)%.%w+$') or name)
end

-- Rex puts the script that an interpreter runs in `script`.
local function handles_navigation(p)
  if p == nil then
    return false
  end
  return passthrough[p.name] == true
    or (p.script ~= nil and passthrough[script_name(p.script)] == true)
end

-- The program a `ps` command line runs: argv[0], or the script when argv[0]
-- is an interpreter. Options before the script are skipped. A path with a
-- space in it is cut short, which fails closed.
local function command_name(args)
  local words = args:gmatch('%S+')
  local name = basename(words() or '')
  if not interpreters[name] then
    return name
  end
  for word in words do
    if word:sub(1, 1) ~= '-' then
      return script_name(word)
    end
  end
  return nil
end

-- Programs such as nvim and fzf use raw mode (ISIG cleared). A shell prompt
-- keeps signals on, so it cannot hide one of them. Fails open.
local function raw_input(ctx)
  local mode, err = rex.block.call(TERMINAL, 'input_mode', ctx)
  return not mode or err ~= nil or mode.signals ~= true
end

-- Covers pipelines (find | fzf) and wrapper scripts: true when a program in
-- `passthrough` runs in the terminal's foreground process group. `anchor` is
-- any process on the terminal; its tpgid names that group. Rex leaves out
-- `foreground` when the group leader has exited (seq 100 | fzf), so this
-- does not depend on it.
local function passthrough_in_foreground_group(anchor)
  -- Explicit columns work on macOS and Linux. `args` comes last because it
  -- has spaces; -ww stops ps from cutting it short.
  local result = rex.exec({
    'ps',
    '-A',
    '-ww',
    '-o',
    'pid=',
    '-o',
    'pgid=',
    '-o',
    'tpgid=',
    '-o',
    'state=',
    '-o',
    'args=',
  }, { timeout = 0.5 })
  if not result or not result.ok or result.timed_out then
    return false
  end

  local anchor_pid, foreground_group = tostring(anchor.pid), nil
  local matched_groups = {}
  for line in result.stdout:gmatch('[^\r\n]+') do
    local pid, group, terminal_group, state, args =
      line:match('^%s*(%d+)%s+(%d+)%s+(%-?%d+)%s+(%S+)%s+(.-)%s*$')
    if pid == anchor_pid then
      foreground_group = terminal_group
    end
    if
      pid
      and not state:match('^[TXZtxz]')
      and passthrough[command_name(args)]
    then
      matched_groups[group] = true
    end
  end
  return matched_groups[foreground_group] == true
end

local function passthrough_running(ctx)
  local process, err = rex.block.call(TERMINAL, 'process', ctx)
  if not process or err then
    return false
  end

  if handles_navigation(process.foreground) then
    return true
  end
  -- Ancestors cover a child on the same PTY, e.g. a shell in nvim :terminal.
  for _, ancestor in ipairs(process.ancestors or {}) do
    if handles_navigation(ancestor) then
      return true
    end
  end
  local anchor = process.foreground or process.child
  return anchor ~= nil
    and anchor.pid ~= nil
    and raw_input(ctx)
    and passthrough_in_foreground_group(anchor)
end

local function source_focused(ctx)
  local view, err = rex.session.view({ session_id = ctx.session_id })
  if not view or err or not view.active_window_id then
    return false
  end
  for _, window in ipairs(view.windows or {}) do
    if window.window_id == view.active_window_id then
      return window.focused_block_id == ctx.block_id
    end
  end
  return false
end

-- Per-pane guard: rex.exec yields, so drop overlapping keys for the same pane.
local in_flight = {}

local function navigate(ctx, key, direction, wrap)
  local session_id, block_id = ctx and ctx.session_id, ctx and ctx.block_id
  if (session_id or '') == '' or (block_id or '') == '' then
    return
  end
  local pane = session_id .. '\0' .. block_id
  if in_flight[pane] then
    return
  end
  in_flight[pane] = true

  local target = { session_id = session_id, block_id = block_id }
  local ok, err = pcall(function()
    local forward = passthrough_running(target)
    -- Check focus after the process checks, because they yield.
    if not source_focused(target) then
      return
    end
    if forward then
      -- pane.send_key bypasses Rex bindings, so this cannot recurse.
      rex.client.queue('pane.send_key', { key = 'ctrl+' .. key })
    else
      rex.session.focus_direction({ direction = direction, wrap = wrap })
    end
  end)
  in_flight[pane] = nil
  if not ok then
    error(err, 0)
  end
end

local M = {}

-- options.wrap: wrap focus at the window edge (default true).
-- options.passthrough: list of process names that get the keys
--   (default { 'nvim', 'fzf', 'mdb' }).
function M.setup(options)
  options = options or {}
  local wrap = options.wrap ~= false
  if options.passthrough then
    passthrough = {}
    for _, name in ipairs(options.passthrough) do
      passthrough[name] = true
    end
  end

  for key, direction in pairs({ h = 'left', j = 'down', k = 'up', l = 'right' }) do
    local action = 'rex_navigate_' .. direction
    rex.action({
      name = action,
      title = 'Navigate ' .. direction .. ' through Neovim and Rex',
      category = 'Navigation',
      repeats = true,
      run = function(ctx)
        navigate(ctx, key, direction, wrap)
      end,
    })
    rex.bind('ctrl+' .. key, action)
  end
end

return M
