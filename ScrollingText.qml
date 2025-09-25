import QtQuick

Item {
    id: root

    property alias text: textElement.text
    property alias pixelSize: textElement.font.pixelSize
    property alias color: textElement.color
    Flickable {
        width: parent.width

        Text {
            id: textElement
            wrapMode: Text.NoWrap  // Pas de wrap, défilement horizontal uniquement
            anchors {
                verticalCenter: parent.verticalCenter
                horizontalCenter: parent.horizontalCenter
            }
        }

        TextMetrics {
            id: textElementWidth
            text: textElement.text
            font: textElement.font
        }

        SequentialAnimation on contentX {
            id: scrollAnimation
            loops: Animation.Infinite  // Pour faire en sorte que l'animation boucle
            running: textElementWidth.width > root.width  // Condition pour démarrer l'animation
            NumberAnimation {
                from: 0
                to: textElementWidth.width - root.width
                duration: 5000  // Durée en millisecondes
            }
            // PauseAnimation {
            //     duration: 2000  // Pause à la fin du défilement (facultatif)
            // }
            NumberAnimation {
                from: textElementWidth.width - root.width
                to: 0
                duration: 0  // Retour instantané à la position de départ
            }
            // PauseAnimation {
            //     duration: 2000  // Pause avant de redémarrer (facultatif)
            // }
        }
    }
}
