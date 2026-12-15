-- Keep only your personal keybinding overrides here. Add new bindings or
-- unbind defaults before replacing them.

-- See current bindings and descriptions:
--   omarchy menu keybindings --print

-- To disable every Omarchy default binding, set this in
-- ~/.config/hypr/hyprland.lua before require("default.hypr.omarchy"), then add
-- only the bindings you want below:
--   omarchy_default_bindings = false

-- To disable all preinstalled app/webapp bindings, set:
--   omarchy_preinstalled_bindings = false

-- Add a new binding.
-- o.bind("SUPER + SHIFT + R", "SSH", "alacritty -e ssh your-server")

-- Change an existing binding by unbinding it first, then binding the key again.
-- This example changes SUPER+SPACE from the launcher to the Omarchy root menu.
-- hl.unbind("SUPER + SPACE")
-- o.bind("SUPER + SPACE", "Omarchy menu", "omarchy-menu toggle root")

-- Disable a default binding without replacing it.
-- hl.unbind("SUPER + SHIFT + B")

-- Logitech MX Keys examples:
o.bind("SUPER + SHIFT + 4", nil, "omarchy-capture-screenshot")
-- o.bind("SUPER + H", nil, "voxtype record toggle")
-- o.bind("SUPER + PERIOD", nil, "omarchy-shell shell toggle omarchy.emojis")

-- Vim-style: SUPER + h/j/k/l swaps the window left/down/up/right.
-- Replaces SUPER+J (was: toggle window split), SUPER+K (was: keybindings menu)
-- and SUPER+L (was: toggle workspace layout); those stay reachable from the Omarchy menu.
hl.unbind("SUPER + J")
hl.unbind("SUPER + K")
hl.unbind("SUPER + L")
o.bind("SUPER + H", "Swap window to the left", hl.dsp.window.swap({ direction = "l" }))
o.bind("SUPER + J", "Swap window down", hl.dsp.window.swap({ direction = "d" }))
o.bind("SUPER + K", "Swap window up", hl.dsp.window.swap({ direction = "u" }))
o.bind("SUPER + L", "Swap window to the right", hl.dsp.window.swap({ direction = "r" }))

-- Vim-style: SUPER + ALT + h/j/k/l snaps the active floating window to the left/bottom/top/right
-- screen edge (see ~/.local/bin/snap-float). No-op on tiled windows.
-- Replaces SUPER+ALT+h/j/k/l focus-by-direction and SUPER+ALT+K (was: tmux keybindings menu, still
-- reachable from the Omarchy menu).
hl.unbind("SUPER + ALT + H")
hl.unbind("SUPER + ALT + J")
hl.unbind("SUPER + ALT + K")
hl.unbind("SUPER + ALT + L")
o.bind("SUPER + ALT + H", "Snap floating window left", "snap-float h")
o.bind("SUPER + ALT + J", "Snap floating window down", "snap-float j")
o.bind("SUPER + ALT + K", "Snap floating window up", "snap-float k")
o.bind("SUPER + ALT + L", "Snap floating window right", "snap-float l")

-- SUPER + U maximizes the window (keeps gaps and bar, unlike SUPER+F fullscreen).
o.bind("SUPER + U", "Maximize window", hl.dsp.window.fullscreen({ mode = "maximized" }))

-- Mnemonics: SUPER + W, release, then a letter. W is for "web" and "window".
-- Replaces SUPER+W (was: close window), which moves to SUPER+W, D.
hl.unbind("SUPER + W")
o.bind("SUPER + W", "Web/window mnemonics", hl.dsp.submap("web"))
hl.define_submap("web", "reset", function()
  o.bind("B", "Browser (Chrome): focus or open", { focus = "google-chrome", launch = "google-chrome-stable" })
  o.bind("T", "Terminal (ghostty): focus or open", "omarchy-launch-or-focus ghostty omarchy-launch-terminal")
  o.bind("E", "Editor (VS Code): focus or open", { focus = "com.microsoft.VSCode", launch = "code" })
  o.bind("D", "Close window", hl.dsp.window.close())
  hl.bind("escape", hl.dsp.submap("reset"))
end)

-- vanyek: keynav clone (Wayland has no global hotkeys)
o.bind("CTRL + apostrophe", "vanyek", "vanyek start")
