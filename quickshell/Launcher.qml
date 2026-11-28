import QtQuick
import Quickshell
import Quickshell.Io

Rectangle {
    height: 30
    width: 30
    radius: 10
    color: Colors.md3.background
    Image {
        anchors.centerIn: parent
        height: 20
        width: 20
        source: "icons/launcher.png"
    }
    Process {
        id: lchProc
        running: false
        command: ["sh","-c","rofi -show drun"]
    }
    MouseArea {
        anchors.fill: parent
        onClicked: lchProc.running = true
    }
}