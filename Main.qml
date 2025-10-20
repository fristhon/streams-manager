import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtMultimedia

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

    Flickable {
        anchors {
            top: header.bottom
            topMargin: 25
            left: header.left
            right: header.right
            bottom: parent.bottom
        }
        clip: true
        boundsBehavior: Flickable.StopAtBounds
        flickableDirection: Flickable.VerticalFlick

        contentWidth: width
        contentHeight: flowItem.implicitHeight

        ScrollBar.vertical: ScrollBar {}

        MouseArea {
            id: flowItem
            width: parent.width
            implicitHeight: flow.implicitHeight

            onClicked: {
                flowItem.forceActiveFocus()
            }

            Flow {
                id: flow
                width: parent.width
                spacing: 50

                Repeater {
                    model: videoController.streams

                    delegate: Rectangle {
                        width: 500
                        height: 300

                        color: "transparent"
                        radius: 5
                        border {
                            width: 1
                            color: "lightgrey"
                        }

                        Rectangle {
                            id: infoRect
                            color: "#f9f9f9"
                            anchors {
                                top: parent.top
                                left: parent.left
                                right: parent.right
                                margins: 2
                            }
                            height: 50

                            TextField {
                                id: textField
                                text: modelData.name
                                anchors.centerIn: parent
                                font {
                                    pixelSize: 22
                                    bold: true
                                }

                                background: Rectangle {
                                    radius: 2
                                    border {
                                        width: textField.cursorVisible ? 1 : 0
                                        color: "green"
                                    }
                                }

                                onEditingFinished: {
                                    modelData.name = text
                                }
                            }
                        }

                        Video {
                            id: video
                            anchors {
                                top: infoRect.bottom
                                left: infoRect.left
                                right: infoRect.right
                                bottom: parent.bottom
                                bottomMargin: 2
                            }

                            source: modelData.source
                            loops: MediaPlayer.Infinite
                            volume: 0
                            fillMode: VideoOutput.Stretch

                            Component.onCompleted: {
                                video.play()
                            }

                            Menu {
                                id: menu

                                MenuItem {
                                    text: "Delete"
                                    onTriggered: videoController.removeStream(
                                                     modelData)
                                }
                            }

                            MouseArea {
                                anchors.fill: parent
                                acceptedButtons: Qt.AllButtons
                                onClicked: event => {
                                               if (event.button === Qt.RightButton) {
                                                   menu.popup()
                                               }
                                           }

                                Repeater {
                                    model: modelData.boxes
                                    delegate: Rectangle {
                                        x: modelData.x
                                        y: modelData.y
                                        width: modelData.width
                                        height: modelData.height
                                        color: "transparent"
                                        border {
                                            color: modelData.type === "person" ? "yellow" : "red"
                                            width: 3
                                        }

                                        Text {
                                            text: `(${modelData.type}) - ${Math.round(
                                                      modelData.confidence * 100)}%`
                                            font {
                                                pixelSize: 16
                                                bold: true
                                            }
                                            x: parent.width + 5
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
