import QtQuick 2.15
import QtQuick.Controls 2.15

ApplicationWindow {
    visible: true
    width: 400
    height: 200
    title: "User Input Example"

    Column {
        anchors.centerIn: parent
        spacing: 15

        // Input Field
        TextField {
            id: nameInput
            placeholderText: "Enter your name"
            width: 200
        }

        // Button
        Button {
            text: "Say Hello"
            onClicked: {
                greeting.text = "Hello, " + nameInput.text + "!"
            }
        }

        // Output Label
        Text {
            id: greeting
            text: "Your greeting will appear here"
            font.pixelSize: 16
        }
    }
}
