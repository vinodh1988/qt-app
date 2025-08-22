import QtQuick 2.15
import QtQuick.Controls 2.15

ApplicationWindow {
    visible: true
    width: 400
    height: 250
    title: "QML Signal Example"

    // 1️⃣ Declare a signal
    signal customSignal(string message)

    Column {
        anchors.centerIn: parent
        spacing: 20

        Button {
            text: "Emit Signal"
            onClicked: {
                // 2️⃣ Emit the signal with a value
                customSignal("Hello from QML signal!")
            }
        }

        Text {
            id: displayText
            text: "Waiting for signal..."
            font.pointSize: 14
        }
    }

    // 3️⃣ Handle the signal
    onCustomSignal: {
        console.log("Received in handler:", message)
        displayText.text = message
    }
}
