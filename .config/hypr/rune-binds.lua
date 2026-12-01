-- Keybinds for Rune Shell (~/Projects/rune-shell), installed at ~/.local/bin/rune-shell.
-- Every command talks to the running shell over its control socket; run
-- `rune-shell --help` for the full list.
local mainMod = "SUPER"
local rune    = os.getenv("HOME") .. "/.local/bin/rune-shell"

local function bind(keys, args, description, opts)
  opts = opts or {}
  opts.description = "rune: " .. description
  hl.bind(keys, hl.dsp.exec_cmd(rune .. " " .. args), opts)
end

-- Core -------------------------------------------------------------------
bind(mainMod .. " + SPACE", "toggle launcher", "Toggle launcher")
bind(mainMod .. " + L", "lock", "Lock screen")
bind(mainMod .. " + ESCAPE", "toggle power", "Toggle power menu")
bind(mainMod .. " + K", "toggle keybinds", "Toggle keybind cheatsheet")
bind(mainMod .. " + COMMA", "toggle settings", "Toggle settings window")
bind(mainMod .. " + SHIFT + R", "reload", "Reload Rune config")

-- Brightness with OSD (volume/brightness keys in binds.lua already show it) --
bind(mainMod .. " + ALT + Up", "brightness up", "Raise brightness", { repeating = true })
bind(mainMod .. " + ALT + Down", "brightness down", "Lower brightness", { repeating = true })

-- Panels -------------------------------------------------------------------
bind(mainMod .. " + V", "toggle clipboard", "Toggle clipboard history")
bind(mainMod .. " + ALT + V", "toggle clipboard", "Toggle clipboard history")
bind(mainMod .. " + SHIFT + B", "toggle bluetooth", "Toggle Bluetooth")
bind(mainMod .. " + ALT + N", "toggle wifi", "Toggle Wi-Fi")
bind(mainMod .. " + ALT + M", "toggle media", "Toggle now playing")
bind(mainMod .. " + ALT + W", "toggle weather", "Toggle weather")
bind(mainMod .. " + ALT + H", "toggle notifications", "Toggle notifications")
bind(mainMod .. " + ALT + A", "toggle sound", "Toggle sound")
bind(mainMod .. " + ALT + C", "toggle calendar", "Toggle calendar")
bind(mainMod .. " + ALT + E", "toggle quick-settings", "Toggle quick settings")

-- Capture ------------------------------------------------------------------
bind(mainMod .. " + SHIFT + S", "screenshot selection", "Screenshot region")
bind(mainMod .. " + Print", "screenshot screen", "Screenshot screen")
bind(mainMod .. " + SHIFT + Print", "screenshot window", "Screenshot active window")
bind(mainMod .. " + ALT + O", "ocr", "Copy text from a screen region")
bind(mainMod .. " + SHIFT + C", "record screen", "Start/stop screen recording")

-- Modes ----------------------------------------------------------------------
bind(mainMod .. " + SHIFT + G", "game-mode toggle", "Toggle game mode")

-- System update in a terminal (sudo needs a real tty) -----------------------
hl.bind(mainMod .. " + SHIFT + U",
  hl.dsp.exec_cmd("ghostty --gtk-single-instance=false --wait-after-command=true -e topgrade"),
  { description = "Run topgrade" })

-- Default apps (Settings → Launcher terminal, Settings → Default Apps) --------
bind(mainMod .. " + T", "launch terminal", "Open terminal")
bind(mainMod .. " + B", "launch browser", "Open browser")
bind(mainMod .. " + E", "launch files", "Open file manager")
