import QtQuick
Rectangle {
  anchors.verticalCenter: parent.verticalCenter
  anchors.right: parent.right
  anchors.rightMargin: 5
  color: Colors.md3.primary
  width: 50
  height:25
  radius: 10
  Text {
    anchors.centerIn: parent
    text: Battery.battery
  }
}

