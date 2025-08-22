import QtQuick 2.15
import QtQuick.Controls
import "."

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
            text: "Referred Button"
            background: buttonBackground {}
        }
    }
}
