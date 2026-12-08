hl.config({
    general = {
        layout = "dwindle",

        allow_tearing = false,

        gaps_in = Vars.windowGapsIn,
        gaps_out = Vars.windowGapsOut,
        border_size = Vars.windowBorderSize,

        col = {
            active_border = Vars.activeWindowBorderColor,
            inactive_border = Vars.inactiveWindowBorderColor,
        },
    },

    dwindle = {
        preserve_split = true,
        smart_split = false,
        smart_resizing = true,
    },
})
