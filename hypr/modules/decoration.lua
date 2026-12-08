hl.config({
    decoration = {
        rounding = Vars.windowRounding,

        blur = {
            enabled = Vars.blurEnabled,
            xray = Vars.blurXray,
            ignore_opacity = true,
            new_optimizations = true,
            size = Vars.blurSize,
            passes = Vars.blurPasses,
        },

        shadow = {
            enabled = Vars.shadowEnabled,
            range = Vars.shadowRange,
            render_power = Vars.shadowRenderPower,
            color = Vars.shadowColor,
        },
    }
})
