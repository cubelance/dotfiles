import QtQuick

Rectangle {
  anchors.centerIn: parent
  color: Colors.md3.background
  width: 75 
  height:30
  radius: 10

  Text {
    text: Time.time
    anchors.centerIn:parent
    font.pixelSize: 14
    color: Colors.md3.on_background
  }
}

