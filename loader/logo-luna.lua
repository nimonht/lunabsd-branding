--
-- Written by FreeBSD-setup: the LunaBSD mark next to the boot menu
-- (loader_logo="luna" in /boot/loader.conf). Drawn by branding/make-art.py:
-- change the script and run it, never this file. On framebuffer consoles
-- (UEFI) the loader draws lunabsd-logo.png instead.
--
-- The moon is yellow where the console has colour. Without colour
-- (loader_color=NO) color.escapefg() and color.resetfg() give "", the same
-- rows come out as plain text, and the moon is still told from the ring by
-- its characters (# " , against : ' .). So no colour is needed
-- (requires_color = false): the loader keeps this logo and does not fall
-- back to FreeBSD's own orb. (m and d are read when the loader first draws
-- the logo, after loader.conf and so loader_color have been read.)
--
-- The picture is 14 rows high and drawn from the row of the menu's top border
-- (shift y = -1), so that it spans the menu frame as FreeBSD's own does.
--
local color = require("color")
local drawer = require("drawer")

local m = color.escapefg(color.YELLOW)
local d = color.resetfg()

drawer.addLogo("luna", {
	ascii = {
		image = {
			"           " .. "........",
			"       " .. "..'''      '''..",
			"     " .. ".:'  " .. m .. ",,\"          " .. d .. "...",
			"    " .. ":'  " .. m .. ",##\"           " .. d .. "'''",
			"   " .. ":  " .. m .. ",###\"               " .. d .. ":",
			"  " .. ":' " .. m .. ",####                " .. d .. "':",
			"  " .. ":  " .. m .. "######                " .. d .. ":",
			"  " .. ":  " .. m .. "######,               " .. d .. ":",
			"  " .. ":. " .. m .. "\"#######,            " .. d .. ".:",
			"   " .. ":  " .. m .. "\"########,,,,,,,,\"  " .. d .. ":",
			"    " .. ":.  " .. m .. "\"############\"  " .. d .. ".:",
			"     " .. "':.  " .. m .. "\"\"######\"\"  " .. d .. ".:'",
			"       " .. "''...      ...''",
			"           " .. "''''''''",
		},
		requires_color = false,
		shift = {x = 0, y = 0},
	},
	fb = {
		image = "/boot/images/lunabsd-logo.png",
		width = 14,
		shift = {x = 0, y = -1},
	},
})
