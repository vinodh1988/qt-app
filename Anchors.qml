import QtQuick 2.15
import QtQuick.Controls 2.15

ApplicationWindow {
    visible: true
    width: 500
    height: 400
    title: "Anchors Example"

    Rectangle {
        id: parentRect
        anchors.fill: parent
        color: "#f0f0f0"

        // 1. Centered rectangle
        Rectangle {
            id: centerBox
            width: 100
            height: 60
            color: "skyblue"
            anchors.centerIn: parentRect
            Text {
                anchors.centerIn: parent
                text: "Center"
            }
        }

        // 2. Top-left corner rectangle
        Rectangle {
            width: 100
            height: 60
            color: "lightgreen"
            anchors.top: parentRect.top
            anchors.left: parentRect.left
            anchors.margins: 10
            Text {
                anchors.centerIn: parent
                text: "Top Left"
            }
        }

        // 3. Right side rectangle, vertically centered
        Rectangle {
            width: 100
            height: 60
            color: "salmon"
            anchors.right: parentRect.right
            anchors.verticalCenter: parentRect.verticalCenter
            anchors.margins: 20
            Text {
                anchors.centerIn: parent
                text: "Right"
            }
        }

        // 4. Bottom rectangle stretched across width
        Rectangle {
            height: 50
            color: "gold"
            anchors.left: parentRect.left
            anchors.right: parentRect.right
            anchors.bottom: parentRect.bottom
            anchors.margins: 10
            Text {
                anchors.centerIn: parent
                text: "Bottom Stretch"
            }
        }
    }
}
