import Quickshell
import Quickshell.Networking
import Quickshell.Hyprland
import QtQuick

Rectangle {
  id: root
  anchors.verticalCenter: parent.verticalCenter
  anchors.right: parent.right
  anchors.rightMargin: 60
  color: Colors.md3.primary
  width: 150
  height:25
  radius: 10
  property string networkName: {
    for (let i = 0; i < Networking.devices.length; i++) {
      if (device.activeConnection) {
        return device.activeConnection.id;
      }
    }
    return "Disconnected";
  } 
  Text {
    anchors.centerIn: parent
    text: root.networkName
  }
}

