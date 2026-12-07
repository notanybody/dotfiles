-- Scale, resolution and arrangement are set from the monitor panel in the top
-- bar, as are refresh rate and rotation, and saved for each monitor in
-- ~/.local/state/omarchy/monitors/settings. This file is for what the panel
-- doesn't cover, and it loads after Omarchy's defaults. A choice made in the
-- panel still wins for that monitor, unless the panel's choices are switched
-- off below.
--
-- See https://wiki.hypr.land/Configuring/Basics/Monitors/
-- List current monitors and supported resolutions with: hyprctl monitors all

-- Ignore the monitor panel's saved choices, so this file alone sets every
-- monitor, such as to keep the same setup in your dotfiles across machines.
-- The panel's changes then last only until Hyprland reloads. With the panel
-- off, match a monitor by its description rather than the port it's in:
-- hl.monitor({ output = "desc:Dell Inc. DELL U2723QE", mode = "preferred", position = "auto", scale = 1.5 })
-- omarchy_monitor_panel_settings = false

-- Scale every monitor without a choice of its own (Omarchy picks "auto").
-- hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1.6 })

-- GTK and XWayland scale, a whole number (Omarchy sets 2 until a scale is
-- chosen in the panel, then follows the lowest monitor scale).
-- hl.env("GDK_SCALE", "1")

-- Keep a monitor off, such as the phantom output an Apple 6K XDR can show.
-- hl.monitor({ output = "DP-3", disabled = true })

-- Run a mode the panel doesn't offer: a resolution below 1080p or of another
-- shape, a fast rate at a resolution other than the current one, or a scale
-- outside its presets.
-- hl.monitor({ output = "DP-2", mode = "2560x1440@144", position = "auto", scale = 1.5 })

-- 10-bit color.
-- hl.monitor({ output = "DP-2", mode = "preferred", position = "auto", scale = 1, bitdepth = 10 })

-- Variable refresh rate (0 = off, 1 = always, 2 = fullscreen only, 3 = fullscreen games/video).
-- hl.config({ misc = { vrr = 2 } })

-- Kept from your earlier monitors.lua, which is saved as monitors.lua.bak.1796664995.
-- Framework Desktop: two Gigabytes through the iDock B10 KVM.
-- Stowed from dotfiles desktop/. Edit THIS file (it's a link into the repo).
-- Don't use Omarchy's monitor-scaling menu: it replaces the link with a plain file.
-- List current monitors and supported modes with: hyprctl monitors all

-- GTK only honors whole numbers. 1 keeps XWayland apps sharp
-- (they may look small on the 4K screen, which is expected).
local omarchy_gdk_scale = 1
hl.env("GDK_SCALE", tostring(omarchy_gdk_scale))

-- Both screens are 2560x1440 *logical* (4K / 1.5 = 1440p), so the shared
-- edge lines up exactly and the mouse doesn't jump crossing over.
-- Match by description, not connector: connector names can change through
-- the KVM. Fill in the exact text from `hyprctl monitors all` on first boot.

-- M27UA: 27" 4K, DisplayPort, left
hl.monitor({ output = "desc:GIGA-BYTE TECHNOLOGY CO. LTD. M27UA 24240B007293", mode = "3840x2160@160", position = "0x0", scale = 1.5 })

-- M27Q: 27" 1440p, HDMI, right. Never use its 3840x2160 mode (it downscales; text gets soft)
hl.monitor({ output = "desc:GIGA-BYTE TECHNOLOGY CO. LTD. M27Q 0x01010101", mode = "2560x1440@143.86", position = "2560x0", scale = 1 })

-- Fallback for anything else plugged in later
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
