import QtQuick
import QtQuick.Controls

ApplicationWindow {
    visible: true
    width: 400
    height: 200
    title: "Glossy Embossed Button"

    Button {
        id: glossyBtn
        text: "Glossy Button"
        anchors.centerIn: parent
        width: 160
        height: 50

        background: Rectangle {
            anchors.fill: parent
            radius: 12

            // Base glossy gradient
            gradient: Gradient {
                GradientStop { position: 0.0; color: "#4facfe" }   // light top
                GradientStop { position: 1.0; color: "#00f2fe" }   // dark bottom
            }

            // Embossed effect: subtle shadow
            border.color: "#1a1a1a"
            border.width: 1

            // Inner glossy shine (top highlight)
            Rectangle {
                anchors {
                    left: parent.left
                    right: parent.right
                    top: parent.top
                }
                height: parent.height / 2
                radius: parent.radius
                gradient: Gradient {
                    GradientStop { position: 0.0; color: "#80ffffff" } // semi-transparent white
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
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
            width: parent.width
            height: parent.height
        }
    }
}
