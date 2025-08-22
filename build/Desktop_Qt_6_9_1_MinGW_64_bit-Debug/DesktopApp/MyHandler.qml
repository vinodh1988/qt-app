import QtQuick
import QtQuick.Controls

ApplicationWindow {
    visible: true
    width: 400
    height: 200
    title: "Signals & Slots Example"

    Button {
        text: "Click Me"
        anchors.centerIn: parent
        onClicked: {
            myHandler.handleButtonClicked()   // call C++ slot
        }
    }
}
