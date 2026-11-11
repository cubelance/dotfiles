import QtQuick

Rectangle {
  anchors.centerIn: parent
  color: Colors.md3.primary
  width: 75 
  height:25
  radius: 10

  Text {
    text: Time.time
    anchors.centerIn:parent
  }
}

