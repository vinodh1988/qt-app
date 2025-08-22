import QtQuick 2.15
import QtQuick.Controls 2.15

ApplicationWindow {
    visible: true
    width: 400
    height: 300

    Text {
        id: label
        anchors.centerIn: parent
        font.pixelSize: 24
    }

    Connections {
        target: notifier
        onMessageChanged: label.text = message
    }
}
