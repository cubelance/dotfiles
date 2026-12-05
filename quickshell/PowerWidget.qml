import QtQuick
import Quickshell
import Quickshell.Io
Rectangle {
    height: 24
    width: 24
    color: "transparent"
    ColoredIcon {
	id: icon    
	implicitHeight: 18
	implicitWidth: 18
	anchors.centerIn: parent
	source: "icons/power.svg"
	color: Colors.md3.on_surface_variant
    }
    Process {
    id: pwrProc
    command: ["sh", "-c", "shutdown now"]
    running: false
    }
    MouseArea {
	hoverEnabled: true    
	anchors.fill: parent
	onClicked: pwrProc.running = true
	onEntered: {
        icon.color = Colors.md3.on_error
}
	onExited: {
        icon.color = Colors.md3.on_surface_variant
	}
    }
}
