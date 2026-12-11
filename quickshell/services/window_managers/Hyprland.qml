pragma Singleton
import Quickshell
import Quickshell.Hyprland

Singleton {
    readonly property var workspaces: Hyprland.workspaces
    readonly property HyprlandWorkspace focusedWorkspace: Hyprland.focusedWorkspace

    function dispatch(request: string): void {
        Hyprland.dispatch(request);
    }

    function focusWorkspace(target: int): void {
        dispatch("hl.dsp.focus({ workspace = " + target + " })");
    }
}
