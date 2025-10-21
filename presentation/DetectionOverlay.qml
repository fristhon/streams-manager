import QtQuick
import QtQuick.Controls

Repeater {
    delegate: Rectangle {
        x: box.x
        y: box.y
        width: box.width
        height: box.height
        color: "transparent"
        border {
            color: objectType === "Person" ? "yellow" : "blue"
            width: 2
        }

        Label {
            text: `ID: ${objectId} (${objectType}) - ${Math.round(
                      confidence * 100)}%`
            color: parent.border.color
            font.pixelSize: 12
            y: -18
        }
    }
}
