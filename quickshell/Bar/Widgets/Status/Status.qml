import QtQuick
import "../../Components/"  // Importing Reusable Components (Pill)
import "./Indicators/"  // Importing Status Indicators (WifiStatus, AudioStatus, BatteryStatus)

Pill {
    id: status

    property bool popupOpen: false

    anchors.verticalCenter: parent.verticalCenter

    width: 170

    Row {
        id: statusRow 

        anchors.centerIn: parent
        x: (parent.width - width) / 2
        spacing: 12

        WifiStatus {
            id: wifiStatus

            anchors.verticalCenter: parent.verticalCenter
        }

        AudioStatus {
            id: audioStatus

            anchors.verticalCenter: parent.verticalCenter
        }

        BatteryStatus {
            id: batteryStatus

            anchors.verticalCenter: parent.verticalCenter
        }
    }

    MouseArea {
        anchors.fill: parent
        
        onClicked: {
            status.popupOpen = !status.popupOpen
        }
    }
}