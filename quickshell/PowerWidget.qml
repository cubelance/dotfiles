import QtQuick
import Quickshell
import Quickshell.Io
Rectangle {
    height: 30
    color: Colors.md3.background
    width: 30
    radius: 10
    anchors.right: parent.right
    anchors.rightMargin: 300
    Image {
        anchors.centerIn: parent
        width: 20
        height: 20
        source: "icons/power.png" 
    }
    Process {
    id: pwrProc
    command: ["sh", "-c", "shutdown now"]
    running: false
    }
    MouseArea {
        anchors.fill: parent
        onClicked: pwrProc.running = true
    }
}