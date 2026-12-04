--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------
local v = require "lua.variables"

-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/
-- and https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/

-- Example window rules that are useful

local suppressMaximizeRule = hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

hl.window_rule({
    -- Fix some dragging issues with XWayland
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

local communication_apps = {
	{class="^net.thunderbird.Thunderbird$"},
	{class="^discord$"},
	{title="^WhatsApp Web$"},
}

for _, app in ipairs(communication_apps) do
	hl.window_rule({
			match = app,
			scrolling_width = 0.8,
			workspace = "10",
	})
end

-- Thunderbird always opens on workspace 10
hl.window_rule({
		name  = "thunderbird-workspace",
		match = { class = "^(net\\.thunderbird\\.Thunderbird|thunderbird)$" },
		workspace = "10",
})

hl.window_rule({
		match = {class="org.pwmt.zathura"},
		scrolling_width = 0.4,
})

------------------------
---- CLAUDE SIDEBAR ----
------------------------
-- Claude spawns hidden on special:claude; SUPER+I (keybindings.lua) toggles it
-- as a pinned overlay. Placed on the RIGHT quarter of whatever
-- monitor shows it, at full height. Window-rule size/move expressions are only
-- evaluated once, so Lua recomputes the geometry whenever the scratchpad is
-- shown, moves to another monitor, or monitors change.

local pad = 12
hl.window_rule({
    name  = "claude-webapp",
    match = { class = "^" .. v.claude_class .. "$" },
    float = true,
    size  = { "monitor_w * 0.25 - " .. (pad * 4), "1080 - " .. (pad * 4) },
    move  = { "monitor_w * 0.75 " ,       tostring(pad * 3) },
    workspace = "special:claude silent",
})

