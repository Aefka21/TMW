# This Python file uses the following encoding: utf-8
import sys
import ctypes
from pathlib import Path

from PySide6.QtWidgets import QApplication
from PySide6.QtQml import QQmlApplicationEngine
from PySide6.QtGui import QIcon, QPixmap
import MultiPlayer
import rc_resources

if __name__ == "__main__":
    app = QApplication(sys.argv)
    engine = QQmlApplicationEngine()

    ctypes.windll.shell32.SetCurrentProcessExplicitAppUserModelID('TMW')

    qml_file = Path(__file__).resolve().parent / "main.qml"
    engine.load(qml_file)
    #my_pixmap = QPixmap("Asset/logo.png")
    my_pixmap = QPixmap(":/images/Asset/logo.png")
    my_icon = QIcon(my_pixmap)
    app.setWindowIcon(my_icon)
    if not engine.rootObjects():
        sys.exit(-1)
    sys.exit(app.exec())
