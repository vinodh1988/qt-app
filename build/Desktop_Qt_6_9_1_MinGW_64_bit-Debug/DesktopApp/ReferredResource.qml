// main.qml
import QtQuick 2.15
import QtQuick.Controls 2.15
import "."
ApplicationWindow {
    visible: true
    width: 400
    height: 300
    title: "Styling Example"


    Rectangle {
        anchors.fill: parent
        color: AppStyle.backgroundColor

        Column {
            anchors.centerIn: parent
            spacing: AppStyle.spacing

            Text {
                text: "Hello AppStyled QML"
                color: AppStyle.textColor
                font.family: AppStyle.fontFamily
                font.pixelSize: AppStyle.headingSize
            }

            Button {
                text: "Click Me"
                background: Rectangle {
                    radius: AppStyle.buttonAppStyle.radius
                    color: AppStyle.buttonAppStyle.bg
                }
                contentItem: Text {
                    text: parent.text
                    color: AppStyle.buttonAppStyle.fg
                    anchors.centerIn: parent
                }
            }
            Button {
                      text: "AppStyled Button"
                      background: Loader {
                                      sourceComponent: AppStyle.buttonBackground
                                  }
                      contentItem: Text {
                          text: parent.text
                          anchors.centerIn: parent
                          color: "white"
                      }
                  }

            Button {
                      text: "Another One"
                      background: Loader {
                                      sourceComponent: AppStyle.buttonBackground
                                  }
                      contentItem: Text {
                          text: parent.text
                          anchors.centerIn: parent
                          color: "white"
                      }
                  }

        }
    }
}
