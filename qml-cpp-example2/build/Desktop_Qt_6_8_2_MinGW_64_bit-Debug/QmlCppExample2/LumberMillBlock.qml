import QtQuick
import QtQuick.Controls.Basic
import QmlCppExample2

Column {
    id: root

    property string name: ""
    required property LumberSawController controller

    spacing: 10

    Text {
        text: root.name
        anchors.horizontalCenter: parent.horizontalCenter
        font.pointSize: 14
    }

    AnimatedImage {
        id: sawImage
        width: 200
        height: 200
        playing: root.controller.isworking
        source: "assets/circular-saw.gif"
        speed: root.controller.sawspeed
        anchors.horizontalCenter: parent.horizontalCenter
    }

    Row {
        spacing: 10
        anchors.horizontalCenter: parent.horizontalCenter

        Button {
            text: "Start"
            onClicked: root.controller.start()
        }

        Button {
            text: "Stop"
            onClicked: root.controller.stop()
        }
    }

    Slider {
        id: slider
        width: 200
        from: 0
        to: 5
        value: root.controller.sawspeed
        anchors.horizontalCenter: parent.horizontalCenter
        onValueChanged: root.controller.sawspeed = value
    }

}
