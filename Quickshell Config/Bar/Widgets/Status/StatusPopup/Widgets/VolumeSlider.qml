import QtQuick
import Quickshell.Services.Pipewire
import "../Components/"

Slider {
    id: root

    readonly property var sink: Pipewire.defaultAudioSink
    readonly property real volume: sink?.audio?.volume ?? 0

    // To Bind the slider with the volume
    PwObjectTracker {
        objects: [root.sink]
    }

    icon: {
        if (sink?.audio?.muted || !(sink?.audio?.volume > 0)) {
            return "volume_off"
        } else {
            return "volume_up"
        }
    }

    value: volume

    // Function to control audio from the slider
    onMoved: function(v) {
        if (sink?.audio) {
            sink.audio.volume = v
        }
    }

    onIconClicked: {
        if (root.sink?.audio) {
            root.sink.audio.muted = !root.sink.audio.muted
        }
    }
}