return {
    -- Input
    keyboardLayout = "us",
    mouseSensitivity = 0.2,

    -- Blur
    blurEnabled = true,
    blurSize = 2,
    blurPasses = 1,
    blurXray = false,

    -- Shadow
    shadowEnabled = false,
    shadowRange = 1,
    shadowRenderPower = 1,
    shadowColor = "#000000",

    -- Gaps
    windowGapsIn = 4,
    windowGapsOut = 8,

    -- Window styling
    windowRounding = 5,
    windowBorderSize = 1,
    activeWindowBorderColor = "#c0caf5",
    inactiveWindowBorderColor = "#1a1b26",

    -- Misc
    volumeStep = 5,
    cursorTheme = "macOS",
    cursorSize = 24,
    followWindow = false,
    enableAnimations = true,

    -- Apps
    appTerminal = "kitty",
    appFiles = "",

    ---- KEYBINDS ----

    -- Workspace actions
    keyFocusWorkspace = "SUPER",
    keyWindowToWorkspace = "SUPER + CTRL",
    keyNextWorkspace = "",
    keyPrevWorkspace = "",
    keyWindowToNext = "",
    keyWindowToPrev = "",

    -- Window actions
    keyToggleFullscreen = "F11",
    keyToggleFloating = "SUPER + W",
    keyCloseWindow = "SUPER + Q",
    keyMoveWindow = "SUPER + Z",
    keyResizeWindow = "SUPER + X",
    keyCenterWindow = "SUPER + C",

    -- Audio
    keyRaiseVolume = "",
    keyLowerVolume = "",
    keyMuteAudio = "",
    keyMuteMic = "SUPER + M",

    -- Utilities
    keyShellPrompt = "SUPER + SUPER_L",
    keyAppLauncher = "SUPER + SPACE",

    keyTerminal = "SUPER + RETURN",
    keyFiles = "SUPER + E",

    keyTODOi = "SUPER + SHIFT + 1",
    keyColorPicker = "SUPER + SHIFT + 2",
    keyScreenshot = "SUPER + SHIFT + 3",
    keyScreenshotRegion = "SUPER + SHIFT + 4",
    keyTODOii = "SUPER + SHIFT + 5",
}

-- COLORS --

-- text #c0caf5
-- subtext-1 #a9b1d6
-- subtext-0 #9aa5ce
-- overlay-1 #565f89
-- overlay-0 #414868
-- base #1a1b26
