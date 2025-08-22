import QtQuick 2.15
import QtQuick.Controls 2.15

ApplicationWindow {
    visible: true
    width: 400
    height: 400
    title: "Anchors Example 2"

    Rectangle {
        id: parentBox
        width: 300
        height: 300
        color: "lightyellow"
        anchors.centerIn: parent

        // Top box anchored to top
        Rectangle {
            id: topBox
            width: 100
            height: 50
            color: "tomato"
            anchors.top: parent.top
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.topMargin: 10
        }

        // Middle box anchored below topBox
        Rectangle {
            id: middleBox
            width: 100
            height: 50
            color: "lightgreen"
            anchors.top: topBox.bottom
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.topMargin: 20
        }

        Rectangle {
           id:  sideBox
            width: 100
            height: 50
            color: "lightgreen"
            anchors.top: topBox.top
            anchors.left: topBox.right
            anchors.verticalCenter: topBox.verticalCenter
            anchors.leftMargin: 20
        }



        // Bottom box anchored to parent bottom
        Rectangle {
            id: bottomBox
            width: 100
            height: 50
            color: "skyblue"
            anchors.bottom: parent.bottom
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottomMargin: 10
        }
    }
}
