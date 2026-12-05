import QtQuick
import Quickshell
import Quickshell.Io

Rectangle {
    height: 24
    width: 24
    color: "transparent"
    ColoredIcon {
        anchors.centerIn: parent	
	source: "icons/logo.svg"
	color: Colors.md3.primary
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
