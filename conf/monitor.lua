-- conf/monitor.lua

hl.monitor({ output = "HDMI-A-1", mode = "2560x1440@144",  position = "0x0",    scale = 1.0 })
hl.monitor({ output = "eDP-1",    mode = "1920x1080@144",  position = "2560x0", scale = 1.0 })

-- Auto-position external monitors (uncomment to use):
-- hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1.0 })

hl.on("monitor.added", function (m)
    -- hl.notification.create({ text = "monitor.added fired: " .. m.name, timeout = 5000, icon = "ok" })

    -- Focus primary monitor
	if m.name == "HDMI-A-1" then
        hl.timer(function()
		    hl.dispatch(hl.dsp.focus({ monitor = m.name }))
        end, { timeout = 100, type = "oneshot" })
        -- XWayland: set HDMI-A-1 as primary
        hl.exec_cmd("xrandr --output " .. m.name ..  " --primary")
	end

end)
