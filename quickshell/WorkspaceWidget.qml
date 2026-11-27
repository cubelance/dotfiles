import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts
Rectangle {
  color: Colors.md3.background
  width: 160
  height: 30
  anchors.left: parent.left
  anchors.leftMargin: 10
  anchors.verticalCenter: parent.verticalCenter
  radius: 10
  RowLayout {
  anchors.centerIn: parent
  spacing: 7
  Repeater {
    model: 5
    

    Rectangle {
      property var ws: Hyprland.workspaces.values.find(w => w.id === index + 1)
      property bool isActive: Hyprland.focusedWorkspace?.id === (index + 1)
      color: isActive ? Colors.md3.primary : (ws ? Colors.md3.secondary : "transparent")
      width: 23
      height: 23
      radius: 5

      Text {
        anchors.centerIn: parent
        color: isActive ? Colors.md3.on_primary : (ws ? Colors.md3.on_secondary : Colors.md3.on_surface)
        text: index + 1
        font.pixelSize: 14
        
        MouseArea {
          anchors.fill: parent
          onClicked: Hyprland.dispatch("workspace " + (index + 1))
        }
      }
    }
  }
}
}

