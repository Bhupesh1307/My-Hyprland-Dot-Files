import QtQuick
import QtQuick.Layouts
import "../../../../../ThemeSwitcher/"  // Importing Themes Configuration from ThemeSwitcher

Rectangle {
    id: root

    property bool active: false
    property string icon
    property string label

    // Used for theme based styling
    readonly property bool isLight: Theme.barBg === Theme.barLightBg

    signal expandRequested()
    
    radius: height/2
    clip: true

    color: {
        if (active) {
            return Theme.primary
        } else {
            if (isLight) {
                return "#ffffff"
            } else {
                return "#32323a"
            }
        }
    }

    border {
        width: 1
        color: isLight? "#6689c9f5" : "#66d9dce1"
    }

    RowLayout {
        anchors.fill: parent

        Item {
            Layout.fillWidth: true
            Layout.fillHeight: true

            Row {
                anchors.fill: parent
                anchors.leftMargin: 25
                spacing: 15

                Text {
                    anchors.verticalCenter: parent.verticalCenter

                    text: root.icon

                    font {
                        family: "Material Symbols Rounded"
                        pixelSize: 28
                    }

                    color: root.isLight? "#000000" : "#ffffff"
                }

                Text {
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
                }
            }
        }

        Item {
            Layout.preferredWidth: 45
            Layout.fillHeight: true

            Text {
                anchors.centerIn: parent
                text: "arrow_forward_ios"
                font {
                    family: "Material Symbols Rounded"
                    pixelSize: 16
                }
                
                color: root.isLight? "#000000" : "#ffffff"
            }

            MouseArea {
                anchors.fill: parent

                onClicked: {
                    root.expandRequested()
                }
            }
        }
    }
}