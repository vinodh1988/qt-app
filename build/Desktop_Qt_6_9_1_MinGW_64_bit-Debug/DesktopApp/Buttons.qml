import QtQuick
import QtQuick.Controls

ApplicationWindow {
    visible: true
    width: 500
    height: 400
    title: "Button Styles Demo"

    Column {
        anchors.centerIn: parent
        spacing: 15

        // 1. Default Button
        Button {
            text: "Default Button"
        }

        // 2. Flat Button
        Button {
            text: "Flat Button"
            flat: true
        }

        // 3. Colored Button (fixed text visibility)
        Button {
            id: blueBtn
            text: "Blue Button"
            background: Rectangle {
                implicitWidth: 120
                implicitHeight: 40
                color: "steelblue"
                radius: 8
            }
            contentItem: Text {
                text: blueBtn.text   // ✅ now it works
                font.pixelSize: 16
                color: "white"
                anchors.centerIn: parent
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
            }
        }

        // 4. Rounded Button
        Button {
            id: roundBtn
            text: "Rounded"
            background: Rectangle {
                implicitWidth: 120
                implicitHeight: 40
                color: "seagreen"
                radius: 20
            }
            contentItem: Text {
                text: roundBtn.text
                color: "white"
                anchors.centerIn: parent
            }
        }

        // 5. Outline Button
        Button {
            id: outlineBtn
            text: "Outline"
            background: Rectangle {
                implicitWidth: 120
                implicitHeight: 40
                color: "transparent"
                border.color: "darkred"
                border.width: 2
                radius: 6
            }
            contentItem: Text {
                text: outlineBtn.text
                color: "darkred"
                anchors.centerIn: parent
            }
        }

        // 6. Icon Button
        Button {
            id: iconBtn
            text: "🔔 Notify"
            background: Rectangle {
                implicitWidth: 140
                implicitHeight: 40
                color: "#444"
                radius: 6
            }
            contentItem: Text {
                text: iconBtn.text
                color: "white"
                font.pixelSize: 16
                anchors.centerIn: parent
            }
        }
    }
}
