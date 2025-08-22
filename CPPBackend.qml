import QtQuick
import QtQuick.Controls

ApplicationWindow {
    visible: true
    width: 400
    height: 300
    title: "Random Message App"

    Column {
        anchors.centerIn: parent
        spacing: 20

        Text {
            id: messageLabel
            text: "Click the button to get a message"
            font.pixelSize: 18
            wrapMode: Text.WordWrap
        }

        Button {
            text: "Get Random Message"
            onClicked: {
                messageLabel.text = backend.randomMessage()
            }
        }
    }
}
