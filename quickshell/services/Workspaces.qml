pragma Singleton
import Quickshell

import "./window_managers"

Singleton {
    function getFocusedWorkspace() {

    }

    function focusWorkspace(target: int) {
        Hypr.focusWorkspace(target);
    }
}
