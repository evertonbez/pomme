import QtQuick
import Quickshell.Io
import qs.Ui
import qs.Commons

// pomme: CPU and memory use on the bar, read straight from /proc every few
// seconds (no process spawned). Click opens btop; the tooltip has the details.
BarWidget {
  id: root
  moduleName: "pomme.system-monitor"

  property int cpuPercent: 0
  property int memPercent: 0
  property real memUsedGiB: 0
  property real memTotalGiB: 0
  property real lastIdle: -1
  property real lastTotal: -1

  function readCpu(text) {
    var line = String(text || "").split("\n")[0]
    var parts = line.trim().split(/\s+/).slice(1).map(Number)
    if (parts.length < 4) return
    var idle = parts[3] + (parts[4] || 0)
    var total = 0
    for (var i = 0; i < parts.length; i++) total += parts[i]
    if (root.lastTotal >= 0 && total > root.lastTotal)
      root.cpuPercent = Math.round(100 * (1 - (idle - root.lastIdle) / (total - root.lastTotal)))
    root.lastIdle = idle
    root.lastTotal = total
  }

  function readMem(text) {
    var values = {}
    var lines = String(text || "").split("\n")
    for (var i = 0; i < lines.length; i++) {
      var m = lines[i].match(/^(\w+):\s+(\d+)/)
      if (m) values[m[1]] = Number(m[2])
    }
    if (!values.MemTotal) return
    var used = values.MemTotal - (values.MemAvailable || values.MemFree || 0)
    root.memPercent = Math.round(100 * used / values.MemTotal)
    root.memUsedGiB = used / 1048576
    root.memTotalGiB = values.MemTotal / 1048576
  }

  FileView {
    id: statFile
    path: "/proc/stat"
    blockLoading: true
    onLoaded: root.readCpu(statFile.text())
  }

  FileView {
    id: memFile
    path: "/proc/meminfo"
    blockLoading: true
    onLoaded: root.readMem(memFile.text())
  }

  Timer {
    interval: 3000
    running: true
    repeat: true
    triggeredOnStart: true
    onTriggered: {
      statFile.reload()
      memFile.reload()
    }
  }

  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  WidgetButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: " " + root.cpuPercent + "%   " + root.memPercent + "%"
    fontSize: Style.font.caption
    horizontalMargin: 6
    active: root.cpuPercent >= 90 || root.memPercent >= 90
    tooltipText: "CPU " + root.cpuPercent + "%\nRAM " + root.memUsedGiB.toFixed(1) + " / " + root.memTotalGiB.toFixed(1) + " GiB (" + root.memPercent + "%)"
    onPressed: function(button) {
      if (root.bar) root.bar.run("pomme-launch-or-focus-tui btop")
    }
  }
}
