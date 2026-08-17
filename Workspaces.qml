import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland
import qs.Commons
import qs.Ui

BarWidget {
  id: root
  moduleName: "arh.workspaces"

  function workspaceById(id) {
    var values = Hyprland.workspaces.values
    for (var i = 0; i < values.length; i++) {
      if (values[i].id === id) return values[i]
    }

    return null
  }

  function barMonitorName() {
    if (root.QsWindow && root.QsWindow.window && root.QsWindow.window.screen) {
      return String(root.QsWindow.window.screen.name || "")
    }
    var win = root.Window ? root.Window.window : null
    if (win && win.screen) {
      return String(win.screen.name || "")
    }
    return ""
  }

  function workspaceMonitorName(id) {
    var workspace = root.workspaceById(id)
    if (workspace && workspace.monitor) {
      if (typeof workspace.monitor === "string") return workspace.monitor
      if (workspace.monitor.name) return String(workspace.monitor.name)
    }
    return id >= 1 && id <= 6 ? "DP-1" : (id >= 7 && id <= 12 ? "eDP-1" : "")
  }

  function workspaceIds() {
    var monitor = root.barMonitorName()
    var baseIds = (monitor === "eDP-1") ? [7, 8, 9, 10, 11, 12] : [1, 2, 3, 4, 5, 6]
    var ids = baseIds.slice()
    var values = Hyprland.workspaces.values

    for (var i = 0; i < values.length; i++) {
      var workspace = values[i]
      var id = workspace.id
      if (id > 0 && root.workspaceMonitorName(id) === monitor && ids.indexOf(id) === -1) {
        ids.push(id)
      }
    }

    ids.sort(function(left, right) { return left - right })
    return ids
  }

  function focusWorkspace(id) {
    if (!root.bar) return
    root.bar.run("hyprctl dispatch " + Util.shellQuote("hl.dsp.focus({ workspace = \"" + id + "\" })"))
  }

  readonly property real trailingGap: root.vertical ? 0 : Style.spaceReal(1.5)

  implicitWidth: grid.implicitWidth + trailingGap
  implicitHeight: grid.implicitHeight

  GridLayout {
    id: grid
    anchors.fill: parent
    anchors.rightMargin: root.trailingGap
    columns: root.vertical ? 1 : root.workspaceIds().length
    columnSpacing: root.vertical ? 0 : Style.space(1)
    rowSpacing: root.vertical ? Style.space(2) : 0

    Repeater {
      model: root.workspaceIds()

      WidgetButton {
        required property int modelData

        readonly property var workspace: root.workspaceById(modelData)
        readonly property bool occupied: workspace !== null && workspace.toplevels.values.length > 0
        readonly property bool focused: Hyprland.focusedWorkspace !== null && Hyprland.focusedWorkspace.id === modelData

        bar: root.bar
        text: String(modelData)
        active: focused
        dimmed: !occupied && !focused
        horizontalMargin: 6
        verticalPadding: 6
        fixedWidth: root.vertical ? root.barSize : Style.space(20)
        fixedHeight: root.barSize
        onPressed: function() { root.focusWorkspace(modelData) }
      }
    }
  }
}