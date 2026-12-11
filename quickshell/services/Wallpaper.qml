pragma Singleton
import Quickshell

Singleton {
    function setWallpaper(path) {
        Quickshell.execDetached(["yinctl", "--img", "~/.wallpapers/" + path])
    }
}
