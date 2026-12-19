import QtQuick
import "../../../../../ThemeSwitcher/"  // Importing Themes Configuration from ThemeSwitcher

Rectangle {
    id: root

    property bool active: false
    property string icon
    property string label
    readonly property bool isLight: Theme.barBg === Theme.barLightBg

    signal toggled()

    radius: height/2

    color: {
        if (active) {
            return Theme.primary
        } else {
            isLight? "#ffffff" : "#32323a"
        }
    }

    border {
        width: 1
        color: isLight? "#6689c9f5" : "#66d9dce1"
    }

    Row {
        anchors.left: root.label !== "" ? parent.left : undefined
        anchors.leftMargin: 28
        anchors.horizontalCenter: root.label === "" ? parent.horizontalCenter : undefined
        anchors.verticalCenter: parent.verticalCenter
        spacing: 15

        Text {
            id: buttonIcon

            anchors.verticalCenter: parent.verticalCenter

            text: root.icon

            font {
                family: "Material Symbols Rounded"
                pixelSize: 28
            }
            
            color: root.isLight? "#000000" : "#ffffff"
        }

        Text {
            id: buttonLabel

            visible: root.label !== ""

            anchors.verticalCenter: parent.verticalCenter

            text: root.label

            font {
                family: "Ubuntu Sans"
                pixelSize: 20
                weight: 600
            }

            color: root.isLight? "#000000" : "#ffffff"
        }
    }

    MouseArea {
        anchors.fill: parent

        onClicked: {
            root.active = !root.active
            root.toggled()
        }
    }
}