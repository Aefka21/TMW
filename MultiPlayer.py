# This Python file uses the following encoding: utf-8
from PySide6.QtCore import QObject, Slot, Signal
from PySide6.QtMultimedia import QMediaPlayer, QAudioOutput, QMediaDevices
from PySide6.QtQml import QmlElement
from PySide6.QtWidgets import QFileDialog, QWidget
from ModelObject import ModelObject
import os

QML_IMPORT_NAME = "Player"
QML_IMPORT_MAJOR_VERSION = 1

@QmlElement
class  MultiPlayer(QObject):
    outputListChanged = Signal()
    playlistChanged = Signal()
    outputAdded = Signal()
    noOutput = Signal()
    musicChanged = Signal()
    playingSignal = Signal()
    pauseSignal = Signal()

    def __init__(self):
        super().__init__()
        self.players = []
        self.audioOutputs = []
        self.playlistPath = []
        self.playlistName = []
        self.devicesInfo = []
        self.userOutput = []
        self.currentIndex = 0
        self.hasSource = False

    @Slot()
    def scanPlaylistName(self):
        self.playlistName.clear()
        for path in self.playlistPath:
            fileExtension = os.path.basename(path)
            name, _ = os.path.splitext(fileExtension)
            self.playlistName.append(ModelObject(name))
        self.playlistChanged.emit()

    @Slot(result=list)
    def getPlaylistName(self):
        return self.playlistName

    @Slot(result=bool)
    def inUserOutput(self, description):
        for output in self.userOutput:
            if description == output:
                return True
        return False

    @Slot(str)
    def addUserOutput(self, description):
        self.userOutput.append(description)
        self.outputAdded.emit()

    @Slot(str)
    def removeUserOutput(self, description):
        self.userOutput.remove(description)
        if self.hasNoOutput():
            self.noOutput.emit()

    @Slot(result=bool)
    def hasNoOutput(self):
        return len(self.userOutput) == 0

    @Slot()
    def scanOutputs(self):
        self.userOutput.clear()
        self.devicesInfo.clear()
        for deviceInfo in QMediaDevices.audioOutputs():
            output = ModelObject(deviceInfo.description())
            self.devicesInfo.append(output)
        self.outputListChanged.emit()
        self.noOutput.emit()

    @Slot(result=list)
    def getOutputs(self):
        return self.devicesInfo

    @Slot()
    def setOutput(self):
        self.stop()
        hadPlaylist = False
        self.currentIndex = 0
        if len(self.playlistPath) > 0:
            hadPlaylist = True
        self.players.clear()
        self.audioOutputs.clear()
        self.playlistName.clear()
        self.playlistPath.clear()
        self.hasSource = False
    
        for deviceInfo in QMediaDevices.audioOutputs():
            if deviceInfo.description() in self.userOutput:
                player = QMediaPlayer(self)
                audioOutput = QAudioOutput(deviceInfo, self)
                player.setAudioOutput(audioOutput)
                player.mediaStatusChanged.connect(self.mediaStatusChanged)
                self.players.append(player)
                self.audioOutputs.append(audioOutput)
        if hadPlaylist:
            self.playlistChanged.emit()
            self.musicChanged.emit()

    def setSource(self):
        for player in self.players:
            player.setSource(self.playlistPath[self.currentIndex])
        self.musicChanged.emit()

    def mediaStatusChanged(self, status):
        if status == QMediaPlayer.MediaStatus.EndOfMedia:
            self.next()

    @Slot(result=bool)
    def hasMusicInPlaylist(self):
        return len(self.playlistName) > 0

    @Slot(str)
    def changeMusicByName(self, name):
        self.currentIndex = self.playlistName.index(ModelObject(name))
        self.setSource()
        self.play()
        self.musicChanged.emit()

    @Slot()
    def next(self):
        if self.hasSource:
            self.currentIndex = (self.currentIndex + 1) % len(self.playlistPath)
            self.setSource()
            self.play()
            self.musicChanged.emit()

    @Slot()
    def prev(self):
        if self.hasSource:
            self.currentIndex = (self.currentIndex - 1) % len(self.playlistPath)
            self.setSource()
            self.play()
            self.musicChanged.emit()

    @Slot()
    def play(self):
        if self.hasSource:
            for player in self.players:
                player.play()
            self.playingSignal.emit()

    @Slot()
    def pause(self):
        for player in self.players:
            player.pause()
        self.pauseSignal.emit()

    def stop(self):
        for player in self.players:
            player.stop()
        self.pauseSignal.emit()

    @Slot(result=bool)
    def isPlaying(self):
        if len(self.players) > 0:
            return self.players[0].isPlaying()
        return False

    @Slot(result=str)
    def getNameMusic(self):
        if len(self.playlistPath) == 0:
            return "No song in playlist"
        else:
            string = self.playlistPath[self.currentIndex]
            fileExtension = os.path.basename(string)
            name, _ = os.path.splitext(fileExtension)
            return name

    @Slot()
    def openFileDialog(self):
        files, _ = QFileDialog.getOpenFileNames(QWidget(), "Select Audio Files", "", "Audio Files (*.mp3)")
        if len(files) > 0:
            for file in files:
                if file not in self.playlistPath:
                    self.playlistPath.append(file)
            if not self.hasSource:
                self.setSource()
                self.hasSource = True
            self.playlistChanged.emit()
            self.musicChanged.emit()
