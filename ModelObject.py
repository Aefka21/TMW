# This Python file uses the following encoding: utf-8
from PySide6.QtCore import QObject, Property


class ModelObject(QObject):
    def __init__(self, name):
        super().__init__()
        self._name = name

    def __eq__(self, other):
        return self._name == other.callableName()

    def callableName(self):
        return self._name

    @Property(str)
    def name(self):
        return self._name
