--
-- Written by FreeBSD-setup: the LunaBSD name in the boot menu
-- (loader_brand="luna" in /boot/loader.conf). Drawn by branding/make-art.py:
-- change the script and run it, never this file. On framebuffer consoles
-- (UEFI) the loader draws lunabsd-brand.png instead.
--
local drawer = require("drawer")

drawer.addBrand("luna", {
	ascii = {
		image = {
"|     .   . ,   . ,---.     ,---. ,---. ,--.",
"|     |   | |\\  | |---|     |---. `---. |   |",
"|     |   | | \\ | |   |     |   |     | |   |",
"`---' `---' `  `' `   '     `---' `---' `--'",
		},
	},
	fb = {
		image = "/boot/images/lunabsd-brand.png",
	},
})
