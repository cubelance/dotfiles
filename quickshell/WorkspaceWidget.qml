import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts
Rectangle {
  color: Colors.md3.surface_container_high
  width: 150
  height: 24
  radius: 10
  RowLayout {
  anchors.centerIn: parent
  spacing: 7
  Repeater {
    model: 5
    

    Rectangle {
      property var ws: Hyprland.workspaces.values.find(w => w.id === index + 1)
      property bool isActive: Hyprland.focusedWorkspace?.id === (index + 1)
      color: isActive ? Colors.md3.primary : (ws ? Colors.md3.surface_container_highest : "transparent")
      width: 20
      height: 20
      radius: 8

      Text {
        anchors.centerIn: parent
        color: isActive ? Colors.md3.on_primary : (ws ? Colors.md3.on_surface_variant : Colors.md3.on_surface)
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

