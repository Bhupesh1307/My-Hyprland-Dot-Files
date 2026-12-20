import Quickshell.Services.Pipewire
import QtQuick
import QtQuick.Layouts
import "../../../../../ThemeSwitcher/"  // Importing Themes Configuration from ThemeSwitcher

RowLayout {
    id: root
    
    property string icon
    property real value
    property string valPercnt: Math.round(value*100) + "%"
    signal moved(real v)

    // Used for theme based styling
    readonly property bool isLight: Theme.barBg === Theme.barLightBg

    spacing: 15

    // Slider Icon
    Text {
        Layout.preferredWidth: 32

        text: root.icon

        font {
            family: "Material Symbols Rounded"
            pixelSize: 32
        }

        color: root.isLight? "#000000" : "#ffffff"
    }

    // Slider Wrapper
    Item {
        Layout.fillWidth: true
        Layout.preferredHeight: 36

        // Slider Track
        Rectangle {
            id: track

            anchors.centerIn: parent
            width: parent.width
            height: 6
            radius: height/2

            color: "#3a3a3c"

            // Slider Progress
            Rectangle {
                id: progress

                anchors.left: parent.left

                width: (track.width * root.value)
                height: parent.height
                radius: height/2

                color: Theme.primary
            }
        }
        MouseArea {
            anchors.fill: parent

            onPressed: function(mouse) {
                root.moved(Math.max(0, Math.min(1, mouse.x / width)))
            }

            onPositionChanged: function(mouse) {
                root.moved(Math.max(0, Math.min(1, mouse.x / width)))
            }
        }
    }

    // Slider Value Text
    Text {
        Layout.preferredWidth: 32

        text: root.valPercnt

        font {
            family: "Ubuntu Sans"
            pixelSize: 20
            weight: Font.DemiBold
        }

        color: root.isLight? "#000000" : "#ffffff"
    }
}