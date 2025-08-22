import QtQuick
import QtQuick.Window
import QtQuick.Controls

import "function.js" as Backend
import "callables.js" as Callables

Window {
    visible: true
    width: 600
    height: 400
    title: qsTr("Hello World")


    property string original: "Hey! QML , is it working"
    property string message: original
    property string alternate: "Modified message: updated"
    property var options: Callables.getTwentyColorNames()
    property var rcolor: options.length>0? options[0]:""
 Column {
    anchors.centerIn:  parent

    ComboBox{
      id: combo
      model: options
      onCurrentTextChanged:  {
        rcolor = combo.currentText
        console.log(rcolor)
      }

    }
    MyRectangle {
       color: rcolor
    }

    Text {

        text: message
        font.pointSize: 24
        color: "tomato"
        font.family: "Helvetica"

        MouseArea {
                 anchors.fill: parent
                 onClicked: {
                     console.log("Text clicked!")
                     console.log(message===original)
                    // message = (message===original)?alternate:original
                     message = Backend.getMessage()
                 }
             }
    }

    Text {

        text: message
        font.pointSize: 24
        color: "blue"
        font.family: "Consolas"

        MouseArea {
                 anchors.fill: parent
                 onClicked: {
                     console.log("Second Text clicked!")
                     console.log(message===original)
                    // message = (message===original)?alternate:original
                     message = Backend.getMessage()
                 }
             }
    }
  }
}
