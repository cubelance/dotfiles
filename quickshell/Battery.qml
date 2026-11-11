pragma Singleton

import Quickshell
import Quickshell.Io
import QtQuick

Singleton {
  id:root
  property string battery: "0"
  Process {
    id: batProc
    command: ["sh", "-c", "cat /sys/class/power_supply/BAT0/capacity | sed 's/$/%/'"]
    running: true
    stdout: StdioCollector {
      onStreamFinished: root.battery = this.text
    }
      
  }
  Timer {
    interval: 60000
    running: true
    repeat: true
    onTriggered: batProc.running = true
  } 
}
