import QtQuick
import QtQuick.Controls

Page {
    title: "Home Page"

    Column {
        anchors.centerIn: parent
        spacing: 10

        Text {
            text: "This is Home Page"
            font.pixelSize: 20
        }

        Button {
            text: "Go to Second Page"
            onClicked: stackView.push(Qt.resolvedUrl("SecondPage.qml"))
        }
    }
}
