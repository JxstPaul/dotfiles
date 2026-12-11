Vars = require("variables")

hl.monitor({
    output   = "DP-1",
    mode     = "1920x1080@165",
    position = "0x0",
    scale    = 1
})

hl.monitor({
    output    = "DP-2",
    mode      = "1920x1080@165",
    position  = "-1080x-650",
    scale     = 1,
    transform = 1
})

hl.on("hyprland.start", function ()
    hl.exec_cmd("yin")
    hl.exec_cmd("qs")
end)

-- Config modules
require("modules.animations")
require("modules.decoration")
require("modules.env")
require("modules.general")
require("modules.input")
require("modules.keybinds")
require("modules.misc")
require("modules.rules")

hl.workspace_rule({ workspace = 1, monitor = "DP-1", persistent = true, default = true })
hl.workspace_rule({ workspace = 5, monitor = "DP-2", persistent = true, default = true })
