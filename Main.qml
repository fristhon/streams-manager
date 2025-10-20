import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtMultimedia

Window {
    width: 640
    height: 480
    visible: true
    title: qsTr("Streams Manager")

    Flickable {
        anchors {
            fill: parent
            margins: 25
        }
        clip: true
        boundsBehavior: Flickable.StopAtBounds
        flickableDirection: Flickable.VerticalFlick

        contentWidth: width
        contentHeight: flowItem.implicitHeight

        ScrollBar.vertical: ScrollBar {}

        Item {
            id: flowItem
            width: parent.width
            implicitHeight: flow.implicitHeight

            Flow {
                id: flow
                width: parent.width
                spacing: 50

                Repeater {

                    // model: videoControler.streams
                    model: [{
                            "source": "file:C:\\Users\\fristhon\\Downloads\\f1.mp4"
                        }, {
                            "source": "file:C:\\Users\\fristhon\\Downloads\\f2.mp4"
                        }, {
                            "source": "file:C:\\Users\\fristhon\\Downloads\\f3.mp4",
                            "boxes": [{
                                    "id": 1,
                                    "x": 100,
                                    "y": 110,
                                    "width": 20,
                                    "height": 20,
                                    "type": "ball",
                                    "confidence": 0.85
                                }]
                        }, {
                            "source": "file:C:\\Users\\fristhon\\Downloads\\f4.mp4",
                            "boxes": [{
                                    "id": 2,
                                    "x": 120,
                                    "y": 150,
                                    "width": 30,
                                    "height": 60,
                                    "type": "person",
                                    "confidence": 0.95
                                }]
                        }]

                    delegate: Rectangle {

                        width: 500
                        height: 300

                        color: "transparent"
                        radius: 5
                        border {
                            width: 1
                            color: "grey"
                        }

                        Video {
                            id: video
                            anchors {
                                fill: parent
                                margins: 2
                            }

                            source: modelData.source
                            loops: MediaPlayer.Infinite
                            volume: 0

                            Component.onCompleted: {
                                video.play()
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
