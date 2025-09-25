import QtQuick 2.9

Item {
    id: root

    property alias bgColor: background.color
    property alias textColor: buttonText.color
    property alias borderColor: background.border.color
    property alias text: buttonText.text
    property alias sizePixel: buttonText.pixelSize
    property alias radius: background.radius
    property bool checked: false
    property bool hovered: buttonMouseArea.containsMouse

    signal clicked()

    Rectangle {
        id: background
        anchors.fill: parent
        border.color: bgColor
        clip: true
        ScrollingText {
            id: buttonText
            width: parent.width
            height: parent.height
            anchors {
                verticalCenter: parent.bottom
                horizontalCenter: parent.horizontalCenter
            }
        }

        MouseArea {
            id: buttonMouseArea

            anchors.fill: parent

            onClicked: {
                root.checked = !root.checked
                root.clicked()
            }

            hoverEnabled: true
        }
    }
}
