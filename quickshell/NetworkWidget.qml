import QtQuick
import Quickshell
import Quickshell.Networking

Rectangle {
      id: root
      readonly property var activeNetwork: {
      let devices = Networking.devices?.values ?? [];
      for (let dev of devices) {
          let found = dev?.networks?.values?.find(n => n.connected);
          if (found) return found;
      }
      return "";
  }
  property string networkName: {
	  if(activeNetwork == 0) return "";
	  return activeNetwork.name;
  }
 readonly property string activeNetworkLength: {
	 let txt = networkName;
	 return txt.length;
  }
  readonly property real itemLength: {
	if(networkName == "") return 0;
	return 5;
}
  color: Colors.md3.secondary_container
  implicitWidth: activeNetworkLength * 9 + 25
  height: 24
  radius: 10
  Row {
    anchors.centerIn: parent
    ColoredIcon {	    
      implicitHeight: 18
      implicitWidth: 18
      source: {
	      if(networkName != "") return "icons/wifi_on.svg"
	      return "icons/wifi_off.svg"
      }      
      color: Colors.md3.on_secondary_container
    }
    Item {
	implicitHeight: itemLength
	implicitWidth: itemLength
    }
    Text {
      id: text
      font.pixelSize: 14
      font.family: "Google Sans"
      text: networkName
      color: Colors.md3.on_secondary_container
    }
  }
}
