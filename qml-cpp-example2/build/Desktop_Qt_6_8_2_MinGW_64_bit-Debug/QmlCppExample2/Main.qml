import QtQuick
import QtQuick.Controls.Basic
import QmlCppExample2

Window {
    width: 640
    height: 480
    visible: true
    title: qsTr("QML and Cpp integration")

    LumberSawController {
        id : sawController
    }

    Column {
        anchors.centerIn: parent
        spacing: 10

        Text {
            text: "Lumber mill control center"
            anchors.horizontalCenter: parent.horizontalCenter
            font.pointSize: 18
        }

        Row{
            spacing: 20


            LumberMillBlock{
                name: "Saw1"

                controller: sawController

            }

            LumberMillBlock{
                name: "Saw2"

                controller: LumberSawController {
                    id: otherSawController

                    sawspeed: 5
                }
            }

            LumberMillBlock{
                name: "Saw3"

                controller: LumberSawController {
                    id: otherSawController2

                    sawspeed: 9
                }
            }
        }

    }

    Image {
        width: 100
        height: 24
        source: "assets/built-with-qt-badge.png"
        anchors {
            right: parent.right
            bottom: parent.bottom
            margins: 10
        }
    }
}
