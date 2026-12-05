import QtQuick
import Quickshell
import Quickshell.Services.UPower
import QtQuick.Controls.Basic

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

    color: {	    
      if (charging == 1) return Colors.md3.tertiary_container
      if (charging == 2) { 
	if (percentage <= 20) return Colors.md3.error_container
	return Colors.md3.secondary_container
        }
        return Colors.md3.secondary_container
    }
  width: 60
  height: 24
  radius: 10
  
  Row {
    anchors.centerIn: parent
  ColoredIcon {
    id: icon
    color: {	    
    if (charging == 1) return Colors.md3.on_tertiary_container
    if (charging == 2) { 
	if (percentage <= 20) return Colors.md3.on_error_container
	return Colors.md3.on_secondary_container
        }
    return Colors.md3.on_secondary_container
    }
    source: {
    if (!percentage) return "icons/battery_unknown.svg"
    if (charging == 1) {
      if (percentage <= 10) return "icons/battery_plus.svg" 
       if (percentage <= 20) return "icons/battery_charging_20.svg"
       if (percentage <= 30) return "icons/battery_charging_30.svg"
       if (percentage <= 50) return "icons/battery_charging_50.svg"
       if (percentage <= 60) return "icons/battery_charging_60.svg"
       if (percentage <= 80) return "icons/battery_charging_80.svg"
       if (percentage <= 90) return "icons/battery_charging_90.svg"
       return "icons/battery_charging_full.svg"
    }
    if (charging == 2) {
       if (percentage <= 10) return "icons/battery_alert.svg"
       if (percentage <= 20) return "icons/battery_0_bar.svg"
       if (percentage <= 30) return "icons/battery_1_bar.svg"
       if (percentage <= 50) return "icons/battery_2_bar.svg"
       if (percentage <= 60) return "icons/battery_3_bar.svg"
       if (percentage <= 80) return "icons/battery_4_bar.svg"
       if (percentage <= 90) return "icons/battery_5_bar.svg"
       return "icons/battery_full.svg"
    }
  }
}
  Text {
    id: battery
    anchors.verticalCenter: parent.verticalCenter
    text: percentage + "%"
    font.pixelSize: 14
    font.family: "Google Sans"
    color: {	    
    if (charging == 1) return Colors.md3.on_tertiary_container
    if (charging == 2) { 
	if (percentage <= 20) return Colors.md3.on_error_container
	return Colors.md3.on_secondary_container
        }
    return Colors.md3.on_secondary_container
    }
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
