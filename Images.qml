
import QtQuick
import QtQuick.Window
import QtQuick.Controls

Window {
    width: 640
    height: 480
    visible: true
    title: "Absolute Path Slideshow"

    // List of absolute paths
    property var images: [
         "file:///D:/images/chennai.jpg",
         "file:///D:/images/branding.jpg",
         "file:///D:/images/ecommerce.jpg",
         "file:///D:/images/films.jpg",
         "file:///D:/images/mumbai.jpg",
         "file:///D:/images/Hyderabad.jpg",

    ]
    property int index: 0

    Image {
        id: img
        anchors.fill: parent
        fillMode: Image.PreserveAspectFit
        source: images[index]
    }

    Timer {
        interval: 2000   // 2 seconds
        running: true
        repeat: true
        onTriggered: {
            index = (index + 1) % images.length
            img.source = images[index]
        }
    }
}
