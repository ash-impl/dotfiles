-- Rex server config. Linux: ~/.config/rex/init.lua, Windows: %AppData%\rex\init.lua.

-- The first character of package.config is the path separator.
local is_windows = package.config:sub(1, 1) == "\\"

-- GlazeWM owns alt on Windows, so focus moves with ctrl there.
local focus_mod = is_windows and "ctrl" or "alt"

local dirs = { h = "left", j = "down", k = "up", l = "right" }

for key, dir in pairs(dirs) do
  rex.bind(focus_mod .. "+" .. key, "pane.focus", { direction = dir })
  if not is_windows then
    rex.bind("alt+" .. dir, "pane.focus", { direction = dir })
  end
  rex.bind("ctrl+p>" .. key, "pane.focus", { direction = dir })
end

if is_windows then
  -- Built-in super+d split is ctrl+d on Windows, which clashes with neovim's half-page scroll.
  rex.unbind("ctrl+d")

  -- Splits on a Windows server always start powershell, and the client's default_shell
  -- only covers new tabs. These actions split and start nushell directly instead.
  local nu = os.getenv("USERPROFILE") .. "\\.cargo\\bin\\nu.exe"

  -- "best_fit" splits along the pane's longer side, measured in pixels.
  local function best_fit(block_id)
    local size = rex.block.call("com.superlogical.terminal", "size", { block_id = block_id })
    if size and size.columns * size.cell_width_px < size.rows * size.cell_height_px then
      return "vertical"
    end
    return "horizontal"
  end

  local function split_nu(name, title, direction)
    rex.action{
      name = name,
      title = title,
      run = function(ctx)
        -- Start in the folder the current pane is in, like the built-in split.
        local here = rex.block.call("com.superlogical.terminal", "pwd", { block_id = ctx.block_id })
        local _, err = rex.session.new_split{
          session_id = ctx.session_id,
          anchor_id = ctx.block_id,
          direction = direction or best_fit(ctx.block_id),
          side = "after",
          focus = true,
          layout = rex.layout.block{
            flavor = "com.superlogical.terminal.shell",
            options = { command = { nu }, shell = "none", cwd = here and here.pwd or nil },
          },
        }
        if err then error(err, 0) end
      end,
    }
  end

  split_nu("split_nu", "Split Pane (Nushell)")
  split_nu("split_nu_down", "Split Pane Down (Nushell)", "vertical")
  split_nu("split_nu_right", "Split Pane Right (Nushell)", "horizontal")

  rex.bind("alt+n", "split_nu")
  rex.bind("ctrl+p>n", "split_nu")
  rex.bind("ctrl+p>d", "split_nu_down")
  rex.bind("ctrl+p>r", "split_nu_right")
else
  rex.bind("alt+n", "pane.split", { direction = "best_fit" })
  rex.bind("ctrl+p>n", "pane.split", { direction = "best_fit" })
  rex.bind("ctrl+p>d", "pane.split", { direction = "down" })
  rex.bind("ctrl+p>r", "pane.split", { direction = "right" })
end

rex.bind("ctrl+p>x", "pane.close")
rex.bind("ctrl+p>f", "pane.zoom")
rex.bind("ctrl+p>c", "pane.rename")
rex.bind("ctrl+p>p", "pane.focus_next")
rex.bind("ctrl+p>ctrl+p", "pane.send_key", { key = "ctrl+p" })
