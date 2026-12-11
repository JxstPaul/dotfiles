pragma Singleton
import Quickshell

import "./window_managers"

Singleton {
    function getWM() {
        return Hypr; // Temporarely just returns Hyprland
    }

    function getFocusedWorkspace() {
    }

    function focusWorkspace(target) {
        getWM.focusWorkspace(target);
    }
}
