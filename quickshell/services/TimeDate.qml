pragma Singleton
import Quickshell

Singleton {
    function format(fmt: string): string {
        return Qt.formatDateTime(sys.date, fmt);
    }

    SystemClock {
        id: sys
        precision: SystemClock.Minutes
    }
}
