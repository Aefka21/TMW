[app]
# title of your application
title = TMW
# project directory. the general assumption is that project_dir is the parent directory
# of input_file
project_dir = .
# source file path
input_file = C:\Users\CongBinh\Desktop\QtProject\TMW\main.py
# directory where exec is stored
exec_directory = .
# path to .pyproject project file
project_file = TMW.pyproject
# application icon
icon = C:\Users\CongBinh\Desktop\QtProject\TMW\Asset\logo.ico

[python]
# python path
python_path = C:\Users\CongBinh\Desktop\QtProject\TMW\tmw-env\Scripts\python.exe
# python packages to install
# ordered-set = increase compile time performance of nuitka packaging
# zstandard = provides final executable size optimization
packages = Nuitka==2.1
# buildozer = for deploying Android application
android_packages = buildozer==1.5.0,cython==0.29.33

[qt]
# comma separated path to qml files required
# normally all the qml files required by the project are added automatically
qml_files = MyButton.qml,Onglet.qml,ScrollingText.qml,main.qml
# excluded qml plugin binaries
excluded_qml_plugins = QtCharts,QtQuick3D,QtSensors,QtTest,QtWebEngine
# qt modules used. comma separated
modules = Gui,Qml,QuickControls2,QuickTemplates2,Network,OpenGL,Widgets,Core,Quick,Multimedia,QmlModels
# qt plugins used by the application
plugins = egldeviceintegrations,multimedia,generic,iconengines,xcbglintegrations,tls,accessiblebridge,imageformats,qmltooling,styles,networkaccess,platforms/darwin,scenegraph,platformthemes,platforminputcontexts,networkinformation,platforms

[android]
# path to pyside wheel
wheel_pyside = 
# path to shiboken wheel
wheel_shiboken = 
# plugins to be copied to libs folder of the packaged application. comma separated
plugins = 

[nuitka]
# usage description for permissions requested by the app as found in the info.plist file
# of the app bundle
# eg = extra_args = --show-modules --follow-stdlib
macos.permissions = 
# (str) specify any extra nuitka arguments
extra_args = --standalone --quiet --noinclude-qt-translations --windows-disable-console --windows-icon-from-ico=Asset/logo.ico

[buildozer]
# build mode
# possible options = [release, debug]
# release creates an aab, while debug creates an apk
mode = debug
# contrains path to pyside6 and shiboken6 recipe dir
recipe_dir = 
# path to extra qt android jars to be loaded by the application
jars_dir = 
# if empty uses default ndk path downloaded by buildozer
ndk_path = 
# if empty uses default sdk path downloaded by buildozer
sdk_path = 
# other libraries to be loaded. comma separated.
# loaded at app startup
local_libs = 
# architecture of deployed platform
# possible values = ["aarch64", "armv7a", "i686", "x86_64"]
arch = 

