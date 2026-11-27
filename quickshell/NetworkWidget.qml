import QtQuick
import Quickshell
import Quickshell.Networking

Rectangle {
  readonly property string a: Networking.devices.name
  anchors.verticalCenter: parent.verticalCenter
  anchors.right: parent.right
  anchors.rightMargin: 75
  color: Colors.md3.background
  width: 150
  height:30
  radius: 10
  Row {
    anchors.centerIn: parent
    Text {
      anchors.centerIn: parent
      text: a
    }
  }
}