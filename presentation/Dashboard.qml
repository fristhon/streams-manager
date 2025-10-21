import QtQuick
import QtQuick.Controls
import QtMultimedia

Flickable {

    clip: true
    boundsBehavior: Flickable.StopAtBounds
    flickableDirection: Flickable.VerticalFlick

    contentWidth: width
    contentHeight: flowArea.implicitHeight

    ScrollBar.vertical: ScrollBar {}

    MouseArea {
        id: flowArea
        width: parent.width
        implicitHeight: flow.implicitHeight

        onClicked: {
            flowArea.forceActiveFocus()
        }

        Flow {
            id: flow
            width: parent.width
            spacing: 50

            Menu {
                id: menu

                property QtObject stream

                function myOpen(stream) {
                    menu.stream = stream
                    menu.popup()
                }

                MenuItem {
                    text: "Delete"
                    onTriggered: videoController.removeStream(menu.stream)
                }

                MenuItem {
                    text: menu.stream?.isDetecting ? "Stop Detection" : "Start Detection"
                    onTriggered: {
                        menu.stream.isDetecting = !menu.stream.isDetecting
                    }
                }
            }

            Repeater {
                model: videoController.streams

                delegate: Rectangle {
                    width: 700
                    height: 400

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

                        MouseArea {
                            anchors.fill: parent
                            acceptedButtons: Qt.AllButtons
                            onClicked: event => {
                                           if (event.button === Qt.RightButton) {
                                               menu.myOpen(modelData)
                                           }
                                       }

                            DetectionOverlay {
                                model: modelData.detectionModel
                            }
                        }
                    }
                }
            }
        }
    }
}
