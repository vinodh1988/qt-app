import QtQuick 2.15
import QtQuick.Controls 2.15

ApplicationWindow {
    visible: true
    width: 400
    height: 400
    title: "Dynamic Shape Switcher"

    property int shapeIndex: 0

    Timer {
        id: shapeTimer
        interval: 2000    // 2 seconds
        running: true
        repeat: true
        onTriggered: {
            shapeIndex = (shapeIndex + 1) % 3  // cycle through 3 shapes
            shapeLoader.sourceComponent = [
                rectShape, circleShape, triangleShape
            ][shapeIndex]
        }
    }

    // Loader will load whichever component is selected
    Loader {
        id: shapeLoader
        anchors.centerIn: parent
        sourceComponent: rectShape
    }

    // Shape 1 - Rectangle
    Component {
        id: rectShape
        Rectangle {
            width: 150
            height: 150
            color: "steelblue"
            radius: 20
            border.color: "white"
            border.width: 3
        }
    }

    // Shape 2 - Circle
    Component {
        id: circleShape
        Rectangle {
            width: 150
            height: 150
            color: "tomato"
            radius: width/2
            border.color: "black"
            border.width: 3
        }
    }

    // Shape 3 - Triangle
    Component {
        id: triangleShape
        Canvas {
            width: 160
            height: 160
            onPaint: {
                var ctx = getContext("2d")
                ctx.clearRect(0,0,width,height)
                ctx.beginPath()
                ctx.moveTo(width/2, 0)
                ctx.lineTo(width, height)
                ctx.lineTo(0, height)
                ctx.closePath()
                ctx.fillStyle = "gold"
                ctx.fill()
                ctx.strokeStyle = "black"
                ctx.lineWidth = 3
                ctx.stroke()
            }
        }
    }
}
