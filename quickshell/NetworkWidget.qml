import QtQuick
import Quickshell
import Quickshell.Networking

Rectangle {
  readonly property var activeNetwork: {
      const devices = Networking.devices?.values ?? [];
      for (const dev of devices) {
          const found = dev?.networks?.values?.find(n => n.connected);
          if (found) return found;
      }
      return null;
  }
  property string networkName: activeNetwork.name
  anchors.verticalCenter: parent.verticalCenter
  anchors.right: parent.right
  anchors.rightMargin: 75
  color: Colors.md3.background
  width: 150
  height:30
  radius: 10
  Row {
    anchors.fill: parent
    Text {
      anchors.centerIn: parent
      text: networkName
      color: Colors.md3.on_background
    }
  }
}