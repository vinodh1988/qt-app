import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Shapes 1.15

ApplicationWindow {
    visible: true
    width: 400
    height: 400
    title: "Dynamic Shape Changer"

    Rectangle {
        anchors.fill: parent
        color: "black"

        Item {
            id: shapeContainer
            width: 200
            height: 200
            anchors.centerIn: parent
        }

        Connections {
            target: shapeChanger
            onShapeChanged: {
                // remove old shape
                shapeContainer.children.forEach(c => c.destroy())

                if (newShape === "Rectangle") {
                    Qt.createQmlObject('import QtQuick; Rectangle { width: 150; height: 100; color: "red"; anchors.centerIn: parent }',
                                       shapeContainer, "dynamicRect")
                } else if (newShape === "Ellipse") {
                    Qt.createQmlObject('import QtQuick; Rectangle { width: 120; height: 120; radius: 60; color: "blue"; anchors.centerIn: parent }',
                                       shapeContainer, "dynamicEllipse")
                } else if (newShape === "Triangle") {
                    Qt.createQmlObject('import QtQuick; Canvas { width: 150; height: 150; anchors.centerIn: parent; onPaint: { var ctx = getContext("2d"); ctx.fillStyle = "green"; ctx.beginPath(); ctx.moveTo(width/2, 0); ctx.lineTo(0, height); ctx.lineTo(width, height); ctx.closePath(); ctx.fill(); } }',
                                       shapeContainer, "dynamicTriangle")
                }
            }
        }
    }
}
