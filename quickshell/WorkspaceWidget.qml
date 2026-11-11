import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts

RowLayout {
  anchors.margins: 8
  anchors.verticalCenter: parent.verticalCenter
  anchors.leftMargin: 5
  Repeater {
    model: 5

    Rectangle {
      property var ws: Hyprland.workspaces.values.find(w => w.id === index + 1)
      property bool isActive: Hyprland.focusedWorkspace?.id === (index + 1)
      color: isActive ? Colors.md3.secondary : (ws ? Colors.md3.tertiary : Colors.md3.primary)
      width: 25
      height: 25
      radius: 10

      Text {
        anchors.centerIn: parent
        color: Colors.md3.on_primary
        text: index + 1
        
        MouseArea {
          anchors.fill: parent
          onClicked: Hyprland.dispatch("workspace " + (index + 1))
        }
      }
    }
  }
  Item {Layout.fillWidth: true}
}
