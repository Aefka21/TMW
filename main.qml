import QtQuick 2.7
import QtQuick.Window 2.3
import Player 1.0

Window {
    id: root
    width: Screen.width
    height: Screen.height
    visibility: Window.Maximized
    visible: true
    color: "black"
    title: qsTr("TMW")

    MultiPlayer {
        id: multiPlayer
        onOutputListChanged: {
            updateOutputModel()
        }
        onPlaylistChanged: {
            updatePlaylistModel()
        }
        onOutputAdded: {
            setOutputButton.text = "Validate"
        }
        onNoOutput: {
            setOutputButton.text = "Choose at least one output"
        }
        onMusicChanged: {
            musicName.text = multiPlayer.getNameMusic()
        }
        onPauseSignal: {
            playImage.source = "qrc:/images/Asset/Play.png"
        }
        onPlayingSignal: {
            playImage.source = "qrc:/images/Asset/Pause.png"
        }
    }

    ListModel {
        id: outputModel
    }

    ListModel {
        id: playlistModel
    }

    function updateOutputModel() {
        outputModel.clear();
        var outputs = multiPlayer.getOutputs();
        for (var i = 0; i < outputs.length; i++) {
            outputModel.append(outputs[i])
        }
    }

    function updatePlaylistModel() {
        playlistModel.clear();
        var names = multiPlayer.getPlaylistName();
        for (var i = 0; i < names.length; i++) {
            playlistModel.append(names[i])
        }
    }

    Rectangle {
        id: logoRect
        color: "#04122D"
        height: root.height * 2 / 6 - root.height / 50
        width: root.width / 6 - root.width / 150
        radius: 20
        x: root.width / 300
        y: root.height / 100

        Image {
            id: logo
            source: "qrc:/images/Asset/logo2.png"
            width: parent.width
            height: parent.width
            fillMode: Image.PreserveAspectFit
            anchors.top: parent.top
            anchors.horizontalCenter: parent.horizontalCenter
        }
    }

    Rectangle {
        id: menu
        color: "#04122D"
        width: root.width / 6 - root.width / 150
        height: root.height * 4 / 6 - root.height / 50
        radius: 20
        x: root.width / 300
        y: logoRect.height + 2.5 * logoRect.y

        Onglet {
            id: collections
            color: {
                if (collections.checked) {
                    return "#48566C";
                } else {
                    return parent.color;
                }
            }
            textColor: {
                if (collections.checked) {
                    return parent.color;
                } else {
                    return "#48566C";
                }
            }
            text: "Output"
            radius: 20
            sizePixel: 20
            width: parent.width
            height: parent.height / 3
            y: parent.height / 6
            checked: true
        }

        Onglet {
            id: musicButton
            color: {
                if (musicButton.checked) {
                    return "#48566C";
                } else {
                    return parent.color;
                }
            }
            textColor: {
                if (musicButton.checked) {
                    return parent.color;
                } else {
                    return "#48566C";
                }
            }
            text: "Music Player"
            radius: 20
            sizePixel: 20
            width: parent.width
            height: parent.height / 3
            y: parent.height * 3 / 6
        }
    }

    Rectangle {
        id: background
        height: root.height - root.height / 50
        width: root.width * 5 / 6 - root.width / 150
        x: root.width / 6 + root.width / 300
        y: root.height / 100
        color: menu.color
        //color2: "#697C93"
        radius: 20

        Rectangle {
            id: collectionPage
            visible: collections.checked
            color: "transparent"
            width: parent.width * 5 / 6
            height: parent.height
            anchors {
                fill: parent
            }

            Rectangle {
                id: pageOutput
                width: parent.width
                height: parent.height
                anchors.fill: parent
                color: "transparent"

                Rectangle {
                    id: banner

                    width: parent.width
                    height: parent.height / 10
                    color: "transparent"
                    y: parent.height / 100

                    Text {
                        id: bannerText
                        anchors {
                            top: parent.top
                            bottom: parent.verticalCenter
                            horizontalCenter: parent.horizontalCenter
                        }

                        text: "Please check if your device is in the list below."
                        color: "#697C93"
                        font.pixelSize: 15
                    }

                    Text {
                        id: bannerText2
                        anchors {
                            bottom: parent.bottom
                            top: parent.verticalCenter
                            horizontalCenter: parent.horizontalCenter
                        }
                        text: "If it is not here, connect it to the Bluetooth and retry."
                        color: "#697C93"
                        font.pixelSize: 15
                    }
                }

                MyButton {
                    id: button
                    radius: 90
                    bgColor: button.hovered ? Qt.lighter("#89043D") : "#89043D"
                    textColor: "#04122D"
                    x: parent.width / 5
                    y: list.height + parent.height / 10
                    text: "Scan"
                    sizePixel: 34
                    width: setOutputButton.width
                    height: setOutputButton.height
                    onClicked: {
                        multiPlayer.scanOutputs()
                    }
                }

                MyButton {
                    id: setOutputButton
                    width: parent.width / 5
                    height: (parent.height - list.height) / 2
                    x: parent.width * 3 / 5
                    y: list.height + parent.height / 10
                    radius: 20
                    bgColor: {
                        if (setOutputButton.text === "Validate") {
                            if (setOutputButton.hovered) {
                                return "darkgreen"
                            } else {
                                return "green"
                            }
                        } else {
                            return "red"
                        }
                    }

                    textColor: "white"
                    text: "Choose at least one output"
                    onClicked: {
                        if (!multiPlayer.hasNoOutput()) {
                            multiPlayer.setOutput()
                            collections.checked = false
                            musicButton.checked = true
                        }
                    }
                }

                Rectangle {
                    id: list
                    width: parent.width
                    height: parent.height * 3 / 4 - (banner.height + banner.y)
                    y: banner.height + banner.y
                    color: "transparent"

                    ListView {
                        id: listView
                        width: parent.width
                        height: parent.height
                        model: outputModel
                        delegate: delegate
                        focus: true
                        anchors.top: parent.top

                        Component {
                            id: delegate
                            Rectangle {
                                id: wrapper
                                width: list.width
                                height: removeOutput.height * 6 / 5
                                color: "transparent"

                                Rectangle {
                                    id: textRect
                                    color: "transparent"
                                    width: list.width * 5 / 6 - list.width / 10
                                    height: addOutput.height
                                    clip: true

                                    ScrollingText {
                                        id: textBlue
                                        width: parent.width
                                        height: parent.height
                                        text: model.name
                                        color: "#697C93"
                                        pixelSize: 20
                                        anchors {
                                            verticalCenter: parent.bottom
                                            horizontalCenter: parent.horizontalCenter
                                        }
                                    }
                                }

                                MyButton {
                                    id: removeOutput
                                    visible: false
                                    width: list.width / 6
                                    height: list.height / 6
                                    x: textRect.width
                                    radius: 20
                                    bgColor: removeOutput.hovered ? "darkblue" : "#697C93"
                                    textColor: removeOutput.hovered ? "#697C93" : "darkblue"
                                    text: "Remove"
                                    sizePixel: 34
                                    onClicked: {
                                        multiPlayer.removeUserOutput(model.name)
                                        addOutput.visible = true
                                        removeOutput.visible = false
                                    }
                                }

                                MyButton {
                                    id: addOutput
                                    visible: true
                                    width: list.width / 6
                                    height: list.height / 6
                                    x: textRect.width
                                    radius: 20
                                    bgColor: addOutput.hovered ? "darkblue" : "#697C93"
                                    textColor: addOutput.hovered ? "#697C93" : "darkblue"
                                    text: "Add"
                                    sizePixel: 34
                                    onClicked: {
                                        multiPlayer.addUserOutput(model.name)
                                        removeOutput.visible = true
                                        addOutput.visible = false
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }

        Rectangle {
            id: audioPage
            visible: musicButton.checked
            color: "transparent"
            width: parent.width * 5 / 6
            height: parent.height
            anchors {
                fill: parent
            }

            MyButton {
                id: goOutput
                width: parent.width / 10
                height: parent.height / 10
                text: "Output"
                radius: 20
                sizePixel: 24
                bgColor: goOutput.hovered ? "darkred" : "red"
                onClicked: {
                    collections.checked = true
                    musicButton.checked = false
                }
            }

            Rectangle {
                id: showPlaylistOut
                width: parent.width / 3 - parent.width / 20
                height: parent.height - parent.height / 20
                x: parent.width * 2 / 3 + parent.width / 40
                y: parent.height / 40
                radius: 20
                color: "red"

                Rectangle {
                    width: parent.width
                    height: parent.height / 10
                    color: "transparent"

                    Text {
                        text: "Playlist"
                        font.pixelSize: 24
                        anchors {
                            horizontalCenter: parent.horizontalCenter
                            verticalCenter: parent.verticalCenter
                        }
                    }

                    Image {
                        id: addPlaylist
                        source: "qrc:/images/Asset/addPlaylist.png"
                        width: parent.width / 10
                        height: parent.width / 10
                        anchors {
                            verticalCenter: parent.verticalCenter
                        }
                        x: parent.width * 17 / 20

                        MouseArea {
                            id: playlistMouseArea
                            anchors.fill: parent
                            hoverEnabled: true
                            onClicked: {
                                multiPlayer.openFileDialog()
                                multiPlayer.scanPlaylistName()
                            }
                        }
                    }
                }

                Rectangle {
                    id: showPlaylistIn
                    width: parent.width * 9 / 10
                    height: parent.height * 9 / 10
                    x: parent.width / 20
                    y: parent.height / 12
                    radius: 20
                    color: "darkred"
                    clip: true

                    ListView {
                        id: listView2
                        width: parent.width
                        height: parent.height * 9 / 10
                        model: playlistModel
                        delegate: delegate2
                        focus: true
                        anchors.top: parent.top

                        Component {
                            id: delegate2
                            Rectangle {
                                id: wrapper2
                                width: showPlaylistIn.width
                                height: playlistNamesRect.height * 3 / 5
                                color: "transparent"

                                Rectangle {
                                    id: playlistNamesRect
                                    color: "transparent"
                                    width: showPlaylistIn.width * 5 / 6 - showPlaylistIn.width / 10
                                    height: showPlaylistIn.height / 10
                                    anchors {
                                        verticalCenter: parent.verticalCenter
                                        horizontalCenter: parent.horizontalCenter
                                    }
                                    clip: true

                                    MouseArea {
                                        id: playlistMouseArea
                                        anchors.fill: parent
                                        onClicked: {
                                            multiPlayer.changeMusicByName(model.name)
                                        }
                                    }

                                    ScrollingText {
                                        id: playlistNameText
                                        width: parent.width
                                        height: parent.height
                                        text: model.name
                                        pixelSize: 20
                                        anchors {
                                            verticalCenter: parent.bottom
                                            horizontalCenter: parent.horizontalCenter
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }

            Rectangle {
                id: musicPlayer
                color: "transparent"
                width: parent.width * 2 / 3 - parent.width / 20
                height: parent.height
                x: parent.width / 30
                anchors {
                    verticalCenter: parent.verticalCenter
                }
                clip: true

                ScrollingText {
                    id: musicName
                    width: parent.width
                    height: parent.height / 10
                    y: parent.height / 5
                    text: "No song in playlist"
                    pixelSize: 34
                    color: "#697C93"
                    anchors {
                        horizontalCenter: parent.horizontalCenter
                    }
                }

                Rectangle {
                    id: audioControl
                    color: "transparent"
                    anchors {
                        horizontalCenter: parent.horizontalCenter
                        bottom: parent.bottom
                    }
                    width: parent.width
                    height: parent.height * 5 / 8
                    y: parent.height / 4

                    Image {
                        id: playImage
                        source: "qrc:/images/Asset/Play.png"
                        width: parent.width / 4
                        height: parent.width / 4
                        fillMode: Image.PreserveAspectFit
                        anchors {
                            verticalCenter: parent.verticalCenter
                            horizontalCenter: parent.horizontalCenter
                        }

                        MouseArea {
                            id: playMouseArea

                            anchors.fill: parent

                            onClicked: {
                                if (multiPlayer.hasMusicInPlaylist()) {
                                    if (!multiPlayer.isPlaying()) {
                                        multiPlayer.play()
                                    } else {
                                        multiPlayer.pause()
                                    }
                                }
                            }
                        }
                    }

                    Image {
                        id: prevImage
                        source: "qrc:/images/Asset/prev.png"
                        width: parent.width / 6
                        height: parent.width / 6
                        fillMode: Image.PreserveAspectFit
                        anchors {
                            left: parent.left
                            verticalCenter: parent.verticalCenter
                        }

                        MouseArea {
                            id: prevMouseArea

                            anchors.fill: parent

                            onClicked: {
                                multiPlayer.prev()
                            }
                        }
                    }

                    Image {
                        id: nextImage
                        source: "qrc:/images/Asset/next.png"
                        width: parent.width / 6
                        height: parent.width / 6
                        fillMode: Image.PreserveAspectFit
                        anchors {
                            right: parent.right
                            verticalCenter: parent.verticalCenter
                        }

                        MouseArea {
                            id: nextMouseArea

                            anchors.fill: parent

                            onClicked: {
                                multiPlayer.next()
                            }
                        }
                    }
                }
            }
        }
    }
}
