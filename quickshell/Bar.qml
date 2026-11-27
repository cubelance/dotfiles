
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
      Rectangle {
        anchors.fill: parent
        color: "transparent"
        radius: 10
        RowLayout  {
          spacing: 40
          anchors.fill: parent
        WorkspaceWidget {   
        }
        ClockWidget {
        }
        NetworkWidget {
        }
        BatteryWidget {
        }
        PowerWidget {
        }
        }
      }
    }
  }
}
