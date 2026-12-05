import QtQuick
import Quickshell
import Quickshell.Networking

Rectangle {
      id: root
      readonly property var activeNetwork: {
      const devices = Networking.devices?.values ?? [];
      for (const dev of devices) {
          const found = dev?.networks?.values?.find(n => n.connected);
          if (found) return found;
      }
      return null;
  }
  property string networkName: activeNetwork.name
  color: Colors.md3.secondary_container
  width: 160
  height: 24
  radius: 10
  Row {
    anchors.centerIn: parent
    ColoredIcon {
      anchors.verticalCenter: root.verticalCenter	    
      implicitHeight: 18
      implicitWidth: 18
      source: {
	      if(networkName != "") return "icons/wifi_on.svg"
	      return "icons/wifi_off.svg"
      }      
      color: Colors.md3.on_secondary_container
    }
    Item {
	    implicitWidth: 5
	    implicitHeight: 5
    }
    Text {
      font.pixelSize: 14
      font.family: "Google Sans"
      text: networkName
      color: Colors.md3.on_secondary_container
    }
  }
}
