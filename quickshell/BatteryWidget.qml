import QtQuick
import Quickshell
import Quickshell.Services.UPower

Rectangle {
  property real percentage: Math.round(UPower.displayDevice.percentage * 100)
  property real timeHoursFull: Math.floor(UPower.displayDevice.timeToFull / 3600)
  property real timeMinutesFull: Math.floor((UPower.displayDevice.timeToFull % 3600) / 60)
  property string timeFull: {
    if(timeHoursFull != 0) return timeHoursFull + "h " + timeMinutesFull + "m"
    return timeMinutesFull + "m"
    }
  property real timeHoursEmpty: Math.floor(UPower.displayDevice.timeToEmpty / 3600)
  property real timeMinutesEmpty: Math.floor((UPower.displayDevice.timeToEmpty % 3600) / 60)
  property string timeEmpty: {
    if(timeHoursEmpty != 0) return timeHoursEmpty + "h " + timeMinutesEmpty + "m"
    return timeMinutesEmpty + "m"
    }
  property real charging: UPower.displayDevice.state

  color: Colors.md3.background
  width: 60
  height: 30
  radius: 10
  
  Row {
    anchors.centerIn: parent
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
    font.pixelSize: 14
    color: Colors.md3.on_background
  }
 }
 Timer {
	 interval: 60000
	 repeat: true
	 running: true
	 onTriggered: battery.text = percentage + "%"
 }
  MouseArea {
    anchors.fill: parent
    hoverEnabled: true
    property string isCharging: charging == 1 ? timeFull : timeEmpty
    onEntered: {
      battery.text = isCharging
    }
    onExited: {
      battery.text = percentage + "%"
    }
  }
}
