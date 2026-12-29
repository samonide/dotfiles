--------------------------------------------------
-- Startup
--------------------------------------------------

hl.on("hyprland.start", function()
	hl.exec_cmd("/home/samonide/seanime")
	hl.timer(function()
		hl.exec_cmd("caelestia shell ipc idleInhibitor enable")
	end, { timeout = 3000, type = "oneshot" })
	-- Show the bar at login (bar.persistent=false, so its state is not persisted)
	hl.exec_cmd(os.getenv("HOME") .. "/.config/caelestia/scripts/bar-show.sh")
end)

--------------------------------------------------
-- Monitor
--------------------------------------------------

hl.monitor({
	output = "",
	mode = "highrr",
	position = "auto",
	scale = 1,
})

--------------------------------------------------
-- Volume controls
--------------------------------------------------

hl.bind(
	"F10",
	hl.dsp.exec_cmd("/home/samonide/.config/caelestia/volumecontrol.sh -o d"),
	{ locked = true, repeating = true }
)

hl.bind(
	"F12",
	hl.dsp.exec_cmd("/home/samonide/.config/caelestia/volumecontrol.sh -o i"),
	{ locked = true, repeating = true }
)

hl.bind("F9", hl.dsp.exec_cmd("/home/samonide/.config/caelestia/volumecontrol.sh -o m"), { locked = true })

--------------------------------------------------
-- Bar (taskbar) toggle
--------------------------------------------------
-- bar.persistent=false in shell.json makes visibility follow Caelestia's
-- "bar" drawer, so this IPC call genuinely hides/shows the bar.
hl.bind("SUPER + B", hl.dsp.exec_cmd("caelestia shell ipc drawers toggle bar"))

--------------------------------------------------
-- Workspace navigation
--------------------------------------------------

hl.bind("SUPER + Tab", hl.dsp.focus({ workspace = "m+1" }))
