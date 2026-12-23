import QtQuick
import Quickshell.Io
import "../Components/"

Slider {
    id: root

    property real level: 0.5

    icon: "wb_sunny"
    value: level

    // Read the current brightness once at startup
    Process {
        running: true
        command: ["brightnessctl", "-m", "-c", "backlight"]

        stdout: StdioCollector {
            onStreamFinished: {
                // device,class,current,percent,max
                const parts = this.text.trim().split("\n")[0].split(",")
                const cur = parseFloat(parts[2])
                const max = parseFloat(parts[4])

                if (max > 0)
                    root.level = cur / max
            }
        }
    }

    // Used for writing. exec() stops a call that is still running,
    // so fast drags don't pile up processes
    Process {
        id: writeProc
    }

    onMoved: function(v) {
        // Don't allow 0:
        const clamped = Math.max(0.01, v)

        root.level = clamped
        writeProc.exec(["brightnessctl", "-q", "-c", "backlight", "set", Math.round(clamped * 100) + "%"])
    }
}