import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Io
import qs.Commons
import qs.Commons as Commons
import qs.Ui

BarWidget {
  id: root
  moduleName: "tonydeagle.omarchmas"

  readonly property string home: Quickshell.env("HOME")
  readonly property string stateDir: home + "/.local/state/omarchy"
  readonly property string themeNamePath: stateDir + "/current/theme.name"
  readonly property string snowModePath: stateDir + "/omarchmas-snow-mode"

  property string themeName: ""
  property string snowMode: "wallpaper"
  property bool opened: false
  property date nowDate: new Date()

  readonly property bool isOmarchmas: themeName === "omarchmas"

  function normalizeSnowMode(raw) {
    var v = String(raw || "").trim().toLowerCase()
    if (v === "wallpaper" || v === "overlay" || v === "off") return v
    return "wallpaper"
  }

  function computeCountdown(now) {
    var y = now.getFullYear()
    var m = now.getMonth() // 0-indexed (11 = December)
    var d = now.getDate()

    if (m === 11 && d === 25) {
      return {
        isChristmas: true,
        days: 0,
        hours: 0,
        minutes: 0,
        barLabel: "❄ Dec 25",
        headline: "Merry Omarchmas!",
        subtitle: "Warm hearth & winter peace",
        progress: 1.0
      }
    }

    var targetYear = (m === 11 && d > 25) ? y + 1 : y
    var target = new Date(targetYear, 11, 25, 0, 0, 0)
    var diffMs = Math.max(0, target.getTime() - now.getTime())
    var totalMinutes = Math.floor(diffMs / 60000)
    var days = Math.floor(totalMinutes / 1440)
    var hours = Math.floor((totalMinutes % 1440) / 60)
    var minutes = totalMinutes % 60

    var barLabel = days > 0 ? ("❄ " + days + "d") : ("❄ " + hours + "h")
    var headline = days > 0
      ? (days + (days === 1 ? " day, " : " days, ") + hours + (hours === 1 ? " hr" : " hrs"))
      : (hours + (hours === 1 ? " hr, " : " hrs, ") + minutes + " min")

    var progress = 0.0
    if (m === 11 && d < 25) {
      var decStart = new Date(y, 11, 1, 0, 0, 0).getTime()
      var decEnd = new Date(y, 11, 25, 0, 0, 0).getTime()
      progress = Math.max(0.0, Math.min(1.0, (now.getTime() - decStart) / (decEnd - decStart)))
    }

    return {
      isChristmas: false,
      days: days,
      hours: hours,
      minutes: minutes,
      barLabel: barLabel,
      headline: headline,
      subtitle: "until Christmas Day",
      progress: progress
    }
  }

  readonly property var countdown: computeCountdown(nowDate)

  function open() {
    root.nowDate = new Date()
    root.opened = true
  }

  function close() {
    root.opened = false
  }

  function toggle() {
    if (root.opened) root.close()
    else root.open()
  }

  function setSnowMode(mode) {
    root.snowMode = normalizeSnowMode(mode)
    Quickshell.execDetached(["omarchy-shell", "tonydeagle.omarchmas", "setSnow", root.snowMode])
  }

  function cycleSnowMode() {
    Quickshell.execDetached(["omarchy-shell", "tonydeagle.omarchmas", "cycleSnow"])
  }

  visible: root.isOmarchmas
  implicitWidth: visible ? button.implicitWidth : 0
  implicitHeight: visible ? button.implicitHeight : 0

  FileView {
    id: themeFile
    path: root.themeNamePath
    watchChanges: true
    printErrors: false
    onFileChanged: reload()
    onLoaded: root.themeName = String(text() || "").trim()
    onLoadFailed: root.themeName = ""
  }

  FileView {
    id: snowModeFile
    path: root.snowModePath
    watchChanges: true
    printErrors: false
    onFileChanged: reload()
    onLoaded: root.snowMode = root.normalizeSnowMode(text())
    onLoadFailed: root.snowMode = "wallpaper"
  }

  Timer {
    interval: 60000
    repeat: true
    running: root.isOmarchmas
    onTriggered: root.nowDate = new Date()
  }

  Timer {
    interval: 1500
    running: true
    onTriggered: {
      themeFile.reload()
      snowModeFile.reload()
      root.nowDate = new Date()
    }
  }

  WidgetButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: root.vertical ? "❄" : root.countdown.barLabel
    labelVisible: true
    hasVisualContent: root.isOmarchmas
    horizontalMargin: 7
    verticalPadding: 7
    tooltipText: root.countdown.headline + " " + root.countdown.subtitle + " (right-click: snowfall)"

    onPressed: function(b) {
      if (b === Qt.RightButton) root.cycleSnowMode()
      else root.toggle()
    }
  }

  PopupCard {
    id: card
    anchorItem: button
    bar: root.bar
    owner: root
    open: root.opened
    contentWidth: Style.space(268)
    contentHeight: fittedContentHeight(cardContent.implicitHeight)

    onOpenChanged: {
      if (!open && root.opened) root.opened = false
    }

    ColumnLayout {
      id: cardContent
      width: parent.width
      spacing: Style.spacing.md

      RowLayout {
        Layout.fillWidth: true
        spacing: Style.spacing.sm

        Text {
          textFormat: Text.PlainText
          text: "❄  Omarchmas"
          color: Commons.Color.accent
          font.family: Style.font.family
          font.pixelSize: Style.font.subtitle
          font.bold: true
          Layout.fillWidth: true
        }

        Text {
          textFormat: Text.PlainText
          text: root.snowMode === "off" ? "Snow off" : (root.snowMode === "overlay" ? "Snow: top" : "Snow: bg")
          color: Commons.Color.muted
          font.family: Style.font.family
          font.pixelSize: Style.font.caption
        }
      }

      ColumnLayout {
        Layout.fillWidth: true
        spacing: Style.spacing.xxs

        Text {
          textFormat: Text.PlainText
          text: root.countdown.headline
          color: Commons.Color.popups.text
          font.family: Style.font.family
          font.pixelSize: Style.font.heading
          font.bold: true
          Layout.fillWidth: true
        }

        Text {
          textFormat: Text.PlainText
          text: root.countdown.subtitle
          color: Commons.Color.muted
          font.family: Style.font.family
          font.pixelSize: Style.font.bodySmall
          Layout.fillWidth: true
        }
      }

      // Cozy December advent progress bar
      Rectangle {
        Layout.fillWidth: true
        height: Style.space(5)
        radius: Style.space(3)
        color: Qt.rgba(Commons.Color.popups.text.r, Commons.Color.popups.text.g, Commons.Color.popups.text.b, 0.12)

        Rectangle {
          width: Math.max(Style.space(6), parent.width * root.countdown.progress)
          height: parent.height
          radius: parent.radius
          gradient: Gradient {
            orientation: Gradient.Horizontal
            GradientStop { position: 0.0; color: "#6fa166" }
            GradientStop { position: 1.0; color: "#e5a147" }
          }
        }
      }

      PanelSeparator {
        Layout.fillWidth: true
      }

      Text {
        textFormat: Text.PlainText
        text: "SNOWFALL"
        color: Commons.Color.muted
        font.family: Style.font.family
        font.pixelSize: Style.font.caption
        font.bold: true
      }

      RowLayout {
        Layout.fillWidth: true
        spacing: Style.spacing.sm

        Button {
          Layout.fillWidth: true
          text: "Behind"
          bordered: true
          selected: root.snowMode === "wallpaper"
          onClicked: root.setSnowMode("wallpaper")
        }

        Button {
          Layout.fillWidth: true
          text: "Overlay"
          bordered: true
          selected: root.snowMode === "overlay"
          onClicked: root.setSnowMode("overlay")
        }

        Button {
          Layout.fillWidth: true
          text: "Off"
          bordered: true
          selected: root.snowMode === "off"
          onClicked: root.setSnowMode("off")
        }
      }

      PanelSeparator {
        Layout.fillWidth: true
      }

      RowLayout {
        Layout.fillWidth: true
        spacing: Style.spacing.sm

        Button {
          Layout.fillWidth: true
          text: "Next Scene"
          bordered: true
          onClicked: Quickshell.execDetached(["omarchy-theme-bg-next"])
        }

        Button {
          Layout.fillWidth: true
          text: "Warmth"
          bordered: true
          onClicked: Quickshell.execDetached(["omarchy-toggle-nightlight"])
        }
      }
    }
  }
}
