import QtQuick
import Quickshell
import Quickshell.Services.UPower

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
  
  Row {
    anchors.centerIn: parent
    anchors.margins: 10
  Image {
    id: icon
    width: 20
    height: 20
    source: {
    if (!percentage) return "icons/battery_unknown.png"
    if (charging == 1) {
      if (percentage <= 10) return "icons/battery_plus.png" 
       if (percentage <= 20) return "icons/battery_charging_20.png"
       if (percentage <= 30) return "icons/battery_charging_30.png"
       if (percentage <= 50) return "icons/battery_charging_50.png"
       if (percentage <= 60) return "icons/battery_charging_60.png"
       if (percentage <= 80) return "icons/battery_charging_80.png"
       if (percentage <= 90) return "icons/battery_charging_90.png"
       return "icons/battery_charging_full"
    }
    if (charging == 2) {
       if (percentage <= 10) return "icons/battery_alert.png"
       if (percentage <= 20) return "icons/battery_0_bar.png"
       if (percentage <= 30) return "icons/battery_1_bar.png"
       if (percentage <= 50) return "icons/battery_2_bar.png"
       if (percentage <= 60) return "icons/battery_3_bar.png"
       if (percentage <= 80) return "icons/battery_4_bar.png"
       if (percentage <= 90) return "icons/battery_5_bar.png"
       return "icons/battery_full.png"
    }
  }
    }
  Text {
    id: battery
    text: percentage + "%"
  }
  }
  MouseArea {
    anchors.fill: parent
    hoverEnabled: true
    property real isCharging: charging == 1 ? timeFull : timeEmpty
    onEntered: {
      battery.text = isCharging
      icon.source = ""
    }
    onExited: {
      battery.text = percentage + "%"
      icon.source = "icons/wifi.png"
    }
  }
}