pragma Singleton
import Quickshell
import Quickshell.Services.Pipewire

Singleton {
    id: root

    readonly property var sink: Pipewire.defaultAudioSink
    readonly property var source: Pipewire.defaultAudioSource

    PwObjectTracker {
        objects: [root.sink, root.source]
    }

    readonly property bool muted: sink.audio.muted
    readonly property real volume: sink.audio.volume
    readonly property int percentage: Math.round(volume * 100)

    readonly property bool sourceMuted: source.audio.muted

    function setVolume(newVolume) {
        sink.audio.muted = false;
        sink.audio.volume = Math.max(0, Math.min(1, newVolume));
    }

    function toggleMute() {
        sink.audio.muted = !sink.audio.muted;
    }

    function increaseVolume() {
        setVolume(volume + 0.05);
    }

    function decreaseVolume() {
        setVolume(volume - 0.05);
    }

    function toggleSourceMute() {
        source.audio.muted = !source.audio.muted;
    }
}
