import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Window {
    width: 640
    height: 480
    visible: true
    title: qsTr("Business Card")
    color: white

    property bool showDetails: fasle

    Component {
        id: contactInfoComponent
        QtObject {
        property string name
        property url photo
        property string occupation
        property string company
        property string address
        property string country
        property string phone
        property string email
        property url  website
    }
    }

    property var myContactInfo

    Component.onCompleted: {
        myContactInfo = contactInfoComponent.createObject(null, {
            "name": "Amit Singh",
            "photo": Qt.resolvedUrl("IDPhoto.png"),
            "occupation": "Engineer",
            "company": "QTGroup",
            "address": "Mumbai",
            "country": "India",
            "phone": "9999999999",
            "email": "amit.singh.exec@gmail.com",
            "website": Qt.url("https://rvasus.blogspot.com/")
        })
    }


    Rectangle {
            anchors.fill: parent
            color: "white"
            border.color: "gray"
            border.width: 1
            radius: 8
            anchors.margins: 10

            RowLayout {
                anchors.fill: parent
                anchors.margins: 20
                spacing: 20

                // Left: Texts
                ColumnLayout {
                    Layout.fillWidth: true
                    Layout.alignment: Qt.AlignLeft | Qt.AlignTop
                    spacing: 10

                    // Always visible
                    Text {
                        text: myContactInfo.name
                        font.pixelSize: 28
                        font.bold: true
                    }

                    // Toggle Info
                    Column {
                        visible: !showDetails
                        spacing: 6
                        Text { text: "Occupation: " + myContactInfo.occupation }
                        Text { text: "Company: " + myContactInfo.company }
                    }

                    Column {
                        visible: showDetails
                        spacing: 6
                        Text { text: "Address: " + myContactInfo.address }
                        Text { text: "Country: " + myContactInfo.country }
                        Text { text: "Phone: " + myContactInfo.phone }
                        Text { text: "Email: " + myContactInfo.email }
                        Text {
                            text: myContactInfo.webSite
                            color: "blue"
                        }
                    }

                    // Toggle Button
                    Rectangle {
                        width: 100; height: 30
                        radius: 8
                        color: "#eeeeee"
                        border.color: "black"
                        Text {
                            anchors.centerIn: parent
                            text: showDetails ? "Basic Info" : "Details"
                        }
                        MouseArea {
                            anchors.fill: parent
                            cursorShape: Qt.PointingHandCursor
                            onClicked: showDetails = !showDetails
                        }
                    }
                }

                // Right: Image
                Rectangle {
                    width: 120
                    height: 120
                    border.color: "black"
                    radius: 10

                    Image {
                        anchors.fill: parent
                        source: myContactInfo.photo
                        fillMode: Image.PreserveAspectFit
                    }
                }
            }
        }

}
