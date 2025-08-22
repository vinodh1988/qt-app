import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Basic

ApplicationWindow {
    visible: true
    width: 400
    height: 200
    title: "Custom Glossy Button"

    Button {
        id: glossyBtn
        text: "Glossy Button"
        anchors.centerIn: parent
        width: 160
        height: 50
        hoverEnabled: true

        background: Rectangle {
            anchors.fill: parent
            radius: 12

            gradient: Gradient {
                GradientStop { position: 0.0; color: glossyBtn.hovered ? "#ff6666" : "#4facfe" }
                GradientStop { position: 1.0; color: glossyBtn.hovered ? "#cc0000" : "#00f2fe" }
            }

            border.color: "#1a1a1a"
            border.width: 1

            Rectangle {
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.top: parent.top
                height: parent.height / 2
                radius: parent.radius
                gradient: Gradient {
                    GradientStop { position: 0.0; color: "#80ffffff" }
                    GradientStop { position: 1.0; color: "#00ffffff" }
                }
            }
        }

        contentItem: Text {
            text: glossyBtn.text
            font.pixelSize: 18
            font.bold: true
            color: "white"
            anchors.centerIn: parent
        }
    }
}
