import Quickshell
import QtQuick
import "../../../../ThemeSwitcher/"    // Importing Themes Configuration from ThemeSwitcher

Rectangle {
    id: root
    
    // Used for theme based styling
    readonly property bool isLight: Theme.barBg === Theme.barLightBg

    color: isLight? "#f7f5ff" : "#0f0f0f"

    border {
        width: 1
        color: isLight? "#89c9f5" : "#2d2d2d"
    }
                
    radius: 25

    SystemClock {
        id: clock
        precision: SystemClock.Seconds
    }

    Text {
        id: clockText

        anchors.verticalCenter: parent.verticalCenter
        anchors.left: parent.left
        anchors.leftMargin: 15

        text: Qt.formatTime(clock.date, "hh:mm:ss A")

        color: root.isLight? "#0f0f0f" : "#ffffff"

        font {
            family: "Poppins"
            pixelSize: 45
            weight: 500
        }
    }
}