import QtQuick
import QtQuick.Controls

Page {
    title: "Second Page"

    Column {
        anchors.centerIn: parent
        spacing: 10

        Text {
            text: "You are on Second Page"
            font.pixelSize: 20
        }

        Button {
            text: "Go Back"
            onClicked: stackView.pop()
        }
    }
}
