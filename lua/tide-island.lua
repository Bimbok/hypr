local mainMod = "SUPER" -- Sets "Windows" key as main modifier

-- Launchers & search
hl.bind(
	"SUPER + R",
	hl.dsp.exec_cmd(
		"/usr/bin/quickshell ipc --any-display -p /usr/share/tide-island call tide toggleApplicationLauncher"
	)
)
hl.bind(
	"SUPER+ Space",
	hl.dsp.exec_cmd("/usr/bin/quickshell ipc --any-display -p /usr/share/tide-island call tide toggleSpotlight")
)
hl.bind(
	mainMod .. " + V",
	hl.dsp.exec_cmd("quickshell ipc --any-display -p /usr/share/tide-island call tide toggleClipboard")
)

-- Island & navigation
hl.bind(
	"SUPER + F",
	hl.dsp.exec_cmd("/usr/bin/quickshell ipc --any-display -p /usr/share/tide-island call island toggle")
)
hl.bind(
	"SUPER + H",
	hl.dsp.exec_cmd("/usr/bin/quickshell ipc --any-display -p /usr/share/tide-island call island toggleStyle")
)
hl.bind(
	"SUPER + Right",
	hl.dsp.exec_cmd("/usr/bin/quickshell ipc --any-display -p /usr/share/tide-island call tide swipeRight")
)
hl.bind(
	"SUPER + Left",
	hl.dsp.exec_cmd("/usr/bin/quickshell ipc --any-display -p /usr/share/tide-island call tide swipeLeft")
)

-- Panels & overlays
hl.bind(
	"SUPER + X",
	hl.dsp.exec_cmd("/usr/bin/quickshell ipc --any-display -p /usr/share/tide-island call tide toggleControlCenter")
)
hl.bind(
	"SUPER + N",
	hl.dsp.exec_cmd(
		"/usr/bin/quickshell ipc --any-display -p /usr/share/tide-island call tide toggleNotificationCenter"
	)
)
hl.bind(
	"SUPER + K",
	hl.dsp.exec_cmd("/usr/bin/quickshell ipc --any-display -p /usr/share/tide-island call tide toggleCalendar")
)
hl.bind(
	"SUPER + B",
	hl.dsp.exec_cmd("/usr/bin/quickshell ipc --any-display -p /usr/share/tide-island call tide toggleWeather")
)
hl.bind(
	"SUPER + I",
	hl.dsp.exec_cmd("/usr/bin/quickshell ipc --any-display -p /usr/share/tide-island call privacy toggle")
)
hl.bind(
	"SUPER + U",
	hl.dsp.exec_cmd("/usr/bin/quickshell ipc --any-display -p /usr/share/tide-island call glance toggle")
)
hl.bind(
	"SUPER + Tab",
	hl.dsp.exec_cmd("/usr/bin/quickshell ipc --any-display -p /usr/share/tide-island call overview toggle")
)
hl.bind(
	"SUPER + Escape",
	hl.dsp.exec_cmd("/usr/bin/quickshell ipc --any-display -p /usr/share/tide-island call tide togglePowerMenu")
)

-- Utilities & widgets
hl.bind(
	"SUPER + J",
	hl.dsp.exec_cmd("/usr/bin/quickshell ipc --any-display -p /usr/share/tide-island call tide togglePlayer")
)
hl.bind(
	"SUPER + Down",
	hl.dsp.exec_cmd("/usr/bin/quickshell ipc --any-display -p /usr/share/tide-island call tide showClock")
)
hl.bind(
	"SUPER + T",
	hl.dsp.exec_cmd("/usr/bin/quickshell ipc --any-display -p /usr/share/tide-island call tide showTimer")
)
hl.bind(
	"SUPER + O",
	hl.dsp.exec_cmd("/usr/bin/quickshell ipc --any-display -p /usr/share/tide-island call tide toggleFileShelf")
)
hl.bind(
	"SUPER + W",
	hl.dsp.exec_cmd("/usr/bin/quickshell ipc --any-display -p /usr/share/tide-island call tide toggleWallpaperPicker")
)

-- Screen recorder
hl.bind(
	"SUPER + G",
	hl.dsp.exec_cmd("/usr/bin/quickshell ipc --any-display -p /usr/share/tide-island call recorder toggle")
)
hl.bind(
	"SUPER + SHIFT + G",
	hl.dsp.exec_cmd("/usr/bin/quickshell ipc --any-display -p /usr/share/tide-island call recorder toggleMic")
)
hl.bind(
	"SUPER + F10",
	hl.dsp.exec_cmd("/usr/bin/quickshell ipc --any-display -p /usr/share/tide-island call recorder saveReplay")
)
