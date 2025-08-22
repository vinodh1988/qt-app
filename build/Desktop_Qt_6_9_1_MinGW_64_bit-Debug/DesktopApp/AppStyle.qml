// AppStyle.qml
import QtQuick 2.15

QtObject {
    // Colors
    property color primaryColor: "#6200EE"
    property color secondaryColor: "#03DAC6"
    property color backgroundColor: "#FFFFFF"
    property color textColor: "#000000"

    // Fonts
    property string fontFamily: "Segoe UI"
    property int headingSize: 20
    property int bodySize: 14

    // Margins / Spacing
    property int padding: 12
    property int spacing: 8

    // Reusable component styles
    property var buttonStyle: QtObject {
        property color bg: primaryColor
        property color fg: "white"
        property int radius: 8
    }

    property Component buttonBackground: Rectangle {
           radius: 10
           color: "#6200EE"
           border.color: "white"
           border.width: 2
       }
}
