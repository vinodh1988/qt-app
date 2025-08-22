import QtQuick
import QtQuick.Controls

ApplicationWindow {
    visible: true
    width: 600
    height: 300
    title: "Random Quotes"

    Rectangle {
        anchors.fill: parent
        color: "#222"

        Column {
            anchors.centerIn: parent
            spacing: 20

            Text {
                id: quoteText
                text: "Fetching quote..."
                wrapMode: Text.Wrap
                font.pixelSize: 20
                color: "white"
                horizontalAlignment: Text.AlignHCenter
                width: parent.width * 0.9
            }

            Text {
                id: authorText
                text: ""
                font.pixelSize: 16
                color: "#ccc"
                horizontalAlignment: Text.AlignHCenter
                width: parent.width * 0.9
            }
        }
    }

    Connections {
        target: quoteManager
        function onNewQuote(content, author) {
            quoteText.text = "\"" + content + "\""
            authorText.text = "- " + author
        }
    }
}
