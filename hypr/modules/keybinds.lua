local fn = require("utilities.functions")

-- Workspace actions
for i = 1, 9 do
    fn.bind(fn.extend(Vars.keyFocusWorkspace, i), hl.dsp.focus({ workspace = i }))
    fn.bind(fn.extend(Vars.keyWindowToWorkspace, i), hl.dsp.window.move({ workspace = i, follow = Vars.followWindow }))
end
fn.bind(Vars.keyNextWorkspace, hl.dsp.focus({ workspace = "+1" }))
fn.bind(Vars.keyPrevWorkspace, hl.dsp.focus({ workspace = "-1" }))

-- Window actions
fn.bind(Vars.keyCloseWindow, hl.dsp.window.close())
fn.bind(Vars.keyToggleFullscreen, hl.dsp.window.fullscreen())
fn.bind({Vars.keyMoveWindow, "SUPER + mouse:272"}, hl.dsp.window.drag())
fn.bind({Vars.keyResizeWindow, "SUPER + mouse:273"}, hl.dsp.window.resize())
fn.bind(Vars.keyCenterWindow, hl.dsp.window.center())
fn.bind(Vars.keyToggleFloating, hl.dsp.window.float())

-- Utilities
fn.bind(Vars.keyShellPrompt, hl.dsp.exec_cmd("qs ipc call pill toggleCommand"), { release = true })
fn.bind(Vars.keyAppLauncher, hl.dsp.exec_cmd("qs ipc call pill toggleLauncher"))

fn.bind(Vars.keyTerminal, hl.dsp.exec_cmd(Vars.appTerminal))
fn.bind(Vars.keyFiles, hl.dsp.exec_cmd(Vars.appFiles))

fn.bind(Vars.keyColorPicker, hl.dsp.exec_cmd("hyprpicker -a"))
fn.bind(Vars.keyScreenshot, hl.dsp.exec_cmd("grim ~/Pictures/Screenshots/$(date +'%Y-%m-%d_%H-%M-%S').png"))
fn.bind(Vars.keyScreenshotRegion, hl.dsp.exec_cmd("grim -g \"$(slurp)\" ~/Pictures/Screenshots/$(date +'%Y-%m-%d_%H-%M-%S').png"))

-- Audio Controls
fn.bind({Vars.keyRaiseVolume, "XF86AudioRaiseVolume"},
    hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ 0; wpctl set-volume @DEFAULT_AUDIO_SINK@ -l 1.0 " .. Vars.volumeStep .. "%+"),
    { locked = true, repeating = true })
fn.bind({Vars.keyLowerVolume, "XF86AudioLowerVolume"},
    hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ 0; wpctl set-volume @DEFAULT_AUDIO_SINK@ " .. Vars.volumeStep .. "%-"),
    { locked = true, repeating = true })
fn.bind({Vars.keyMuteAudio, "XF86AudioMute"}, hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true })
fn.bind(Vars.keyMuteMic, hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true })
