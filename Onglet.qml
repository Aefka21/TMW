import QtQuick

Item {
    id: root

    property alias text: text.text
    property alias sizePixel: text.pixelSize
    property alias radius: onglet.radius
    property alias color: onglet.color
    property alias textColor: text.color
    property bool checked: false

    Rectangle {
        id: onglet
        anchors.fill: parent
        clip: true

        ScrollingText {
            id: text
            width: parent.width
            height: parent.height
            anchors {
                verticalCenter: parent.bottom
                horizontalCenter: parent.horizontalCenter
            }
        }
    }
}
