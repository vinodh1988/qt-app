import QtQuick
import QtQuick.Controls

ApplicationWindow {
    visible: true
    width: 400
    height: 300
    title: "Navigation Example"

    StackView {
        id: stackView
        anchors.fill: parent
        initialItem: HomePage {}
    }
}
