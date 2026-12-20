import QtQuick
import Quickshell
import Quickshell.Wayland
import Quickshell.Widgets
import "../../Components/" // Importing Reusable Components (Pill)

Pill {
    id: windowTitlePill

    property var win: ToplevelManager.activeToplevel    // Getting Active Window
    property string appId: win?.appId ?? "" // Active Window Class
    property var entry: DesktopEntries.heuristicLookup(appId)   // Getting .desktop file for the Active Window

    readonly property int padding: 20
    readonly property int maxWidth: 280

    anchors.verticalCenter: parent.verticalCenter

    visible: win !== null   // The Window Title Pill will be visible only if there's an active window focused

    width: Math.min(pillContent.implicitWidth + padding, maxWidth)    // Width for the pill

    Row {
        id: pillContent

        anchors.centerIn: parent
        spacing: 8

        ClippingRectangle {  // Active Window Icon Container
            id: icon

            anchors.verticalCenter: parent.verticalCenter

            width: 20
            height: 20
            radius: 5

            color: "transparent"

            IconImage {
                id: windowIcon

                anchors.centerIn: parent

                implicitSize: 20

                source: Quickshell.iconPath(
                    windowTitlePill.entry?.icon ??windowTitlePill.appId.toLowerCase(),
                    true    // "" if not true
                )

                visible: source !== ""
            }

            Text {
                id: fallBackIcon // FallBack Icon

                visible: !windowIcon    // Visible only when can't have active window's icon

                anchors.centerIn: parent

                text: "settings_applications"

                color: "#ffffff"

                font {
                    family: "Material Symbols Rounded"
                    pixelSize: 20
                    weight: Font.DemiBold
                }
            }
        }

        Text {
            id: windowTitle

            anchors.verticalCenter: parent.verticalCenter
            width: Math.min(
                implicitWidth,
                windowTitlePill.maxWidth - windowTitlePill.padding - icon.width - pillContent.spacing
            )

            text: windowTitlePill.win?.title ?? ""
            
            color: "#ffffff"

            font {
                family: "Poppins"
                pixelSize: 18
                weight: Font.Medium
            }

            elide: Text.ElideRight
        }
    }
}