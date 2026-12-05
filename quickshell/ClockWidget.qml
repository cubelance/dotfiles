import QtQuick

Rectangle {
  anchors.verticalCenter: parent.verticalCenter	
  color: Colors.md3.secondary_container
  width: 60 
  height: 24
  radius: 10

  Text {
    text: Time.time
    anchors.centerIn:parent
    font.pixelSize: 14
    font.bold: true
    color: Colors.md3.on_secondary_container
  }
}

