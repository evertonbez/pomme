import QtQuick
import qs.Ui
import qs.Commons

// pomme: robot on the bar that opens (or focuses) Claude Code in a centered
// floating window, in ~/Work (pomme-agent-open).
BarWidget {
  id: root
  moduleName: "pomme.agent"

  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  WidgetButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: "󰚩"
    horizontalMargin: 6
    tooltipText: "Claude Code"
    onPressed: function(button) {
      if (root.bar) root.bar.run("pomme-agent-open")
    }
  }
}
