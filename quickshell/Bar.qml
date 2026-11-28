
import Quickshell
import QtQuick
import QtQuick.Layouts
Scope {

  Variants {
    model: Quickshell.screens

    PanelWindow {
      required property var modelData
      screen: modelData
      color: "transparent"
      anchors {
        top: true
        left: true
        right: true
      }
      margins {
        top: 8
        left: 8
        right: 8
      }
      implicitHeight: 30
      RowLayout  {
          spacing: 10
          anchors.fill: parent
          Launcher {
            Layout.leftMargin: 5
          }
          WorkspaceWidget {
          }
          MediaWidget{}
          Item { Layout.fillWidth: true }
          ClockWidget {
            anchors.centerIn: parent
          }
          Item { 
            Layout.fillWidth: true
          }
          NetworkWidget {
          }
          BatteryWidget {
          }
          PowerWidget {
            Layout.rightMargin: 5
          }
        }
    }
  }
}
