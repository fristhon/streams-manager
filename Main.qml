import QtQuick
import QtQuick.Controls

Window {
    width: 640
    height: 480
    visible: true
    title: qsTr("Streams Manager")

    VideoController {
        id: videoController
    }

    Dialog {
        id: addStreamDialog
        width: 500
        height: 200
        anchors.centerIn: parent

        Column {
            spacing: 25
            anchors.centerIn: parent

            TextField {
                id: nameInput
                width: addStreamDialog.width * 0.9
                placeholderText: "Stream Name"
            }

            TextField {
                id: sourceInput
                width: addStreamDialog.width * 0.9
                placeholderText: "Stream Source (can be a file path or a network link)"
            }

            Button {
                text: "Apply"
                enabled: nameInput.length > 0 && sourceInput.length > 0
                onClicked: {
                    videoController.addStream(nameInput.text, sourceInput.text)
                    addStreamDialog.close()
                }
            }
        }
    }

    Rectangle {
        id: header
        anchors {
            horizontalCenter: parent.horizontalCenter
        }
        width: parent.width * 0.95
        height: 60
        color: "grey"

        Row {
            anchors.centerIn: parent
            Button {
                text: "+ Add Stream"
                font.pixelSize: 18
                onClicked: addStreamDialog.open()
            }
        }
    }

    Dashboard {
        anchors {
            top: header.bottom
            topMargin: 25
            left: header.left
            right: header.right
            bottom: parent.bottom
        }
    }
}
