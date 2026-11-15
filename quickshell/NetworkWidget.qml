import QtQuick
import Quickshell
import Quickshell.Networking

Rectangle {
  property real percentage: UPower.displayDevice.percentage * 100
  property real timeFull: UPower.displayDevice.timeToFull
  property real timeEmpty: UPower.displayDevice.timeToEmpty
  property real charging: UPower.displayDevice.state

  anchors.verticalCenter: parent.verticalCenter
  anchors.right: parent.right
  anchors.rightMargin: 5
  color: Colors.md3.primary
  width: 50
  height:25
  radius: 10
}