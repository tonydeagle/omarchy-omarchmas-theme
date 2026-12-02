import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import qs.Commons
import qs.Commons as Commons

Item {
  id: root

  readonly property string home: Quickshell.env("HOME")
  readonly property string stateDir: home + "/.local/state/omarchy"
  readonly property string themeNamePath: stateDir + "/current/theme.name"
  readonly property string snowModePath: stateDir + "/omarchmas-snow-mode"

  property string themeName: ""
  property string snowMode: "wallpaper"
  readonly property bool isOmarchmas: themeName === "omarchmas"
  readonly property bool snowActive: isOmarchmas && snowMode !== "off"

  function normalizeSnowMode(raw) {
    var v = String(raw || "").trim().toLowerCase()
    if (v === "wallpaper" || v === "overlay" || v === "off") return v
    return "wallpaper"
  }

  function setSnowMode(mode) {
    var next = normalizeSnowMode(mode)
    root.snowMode = next
    Quickshell.execDetached([
      "sh", "-c",
      "mkdir -p \"$HOME/.local/state/omarchy\" && printf '%s\\n' \"$1\" > \"$HOME/.local/state/omarchy/omarchmas-snow-mode\"",
      "sh", next
    ])
  }

  function cycleSnowMode() {
    if (snowMode === "wallpaper") setSnowMode("overlay")
    else if (snowMode === "overlay") setSnowMode("off")
    else setSnowMode("wallpaper")
  }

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

  // Catch initial file creation if theme.name wasn't ready at cold shell boot
  Timer {
    interval: 1500
    running: true
    onTriggered: {
      themeFile.reload()
      snowModeFile.reload()
    }
  }

  ShellIpc {
    target: "tonydeagle.omarchmas"

    function setSnow(mode: string): void { root.setSnowMode(mode) }
    function cycleSnow(): void { root.cycleSnowMode() }
    function status(): string {
      return JSON.stringify({
        active: root.isOmarchmas,
        theme: root.themeName,
        snowMode: root.snowMode
      })
    }
  }

  Variants {
    model: Quickshell.screens

    PanelWindow {
      id: snowWindow
      required property var modelData

      screen: modelData
      visible: root.snowActive
      anchors { top: true; bottom: true; left: true; right: true }
      color: "transparent"
      mask: Region {}
      exclusionMode: ExclusionMode.Ignore

      WlrLayershell.namespace: "omarchmas-snowfall"
      WlrLayershell.layer: root.snowMode === "overlay" ? WlrLayer.Overlay : WlrLayer.Bottom
      WlrLayershell.keyboardFocus: WlrKeyboardFocus.None

      Canvas {
        id: snowCanvas
        anchors.fill: parent
        renderStrategy: Canvas.Threaded

        property var flakes: []
        property real elapsed: 0

        function initFlakes() {
          if (width <= 0 || height <= 0) return
          var count = 52
          var list = []
          for (var i = 0; i < count; i++) {
            var depth = Math.random()
            list.push({
              x: Math.random() * width,
              y: Math.random() * height,
              r: 1.0 + depth * 2.4,
              vy: 14 + depth * 28,
              drift: 8 + depth * 18,
              phase: Math.random() * Math.PI * 2,
              freq: 0.45 + Math.random() * 0.65,
              baseAlpha: 0.25 + depth * 0.50,
              warm: Math.random() < 0.12
            })
          }
          flakes = list
        }

        onWidthChanged: initFlakes()
        onHeightChanged: initFlakes()
        Component.onCompleted: initFlakes()

        Timer {
          interval: 33
          repeat: true
          running: snowWindow.visible && Style.animationsEnabled && snowCanvas.width > 0 && snowCanvas.height > 0
          onTriggered: {
            var dt = 0.033
            snowCanvas.elapsed += dt
            var w = snowCanvas.width
            var h = snowCanvas.height
            var list = snowCanvas.flakes
            if (!list || list.length === 0) {
              snowCanvas.initFlakes()
              list = snowCanvas.flakes
            }
            for (var i = 0; i < list.length; i++) {
              var f = list[i]
              f.y += f.vy * dt
              f.x += Math.sin(snowCanvas.elapsed * f.freq + f.phase) * f.drift * dt
              if (f.y > h + f.r * 2) {
                f.y = -f.r * 2
                f.x = Math.random() * w
              }
              if (f.x < -f.r * 2) f.x = w + f.r * 2
              else if (f.x > w + f.r * 2) f.x = -f.r * 2
            }
            snowCanvas.requestPaint()
          }
        }

        onPaint: {
          var ctx = getContext("2d")
          ctx.clearRect(0, 0, width, height)
          if (!flakes || flakes.length === 0) return

          var alphaScale = root.snowMode === "overlay" ? 0.48 : 0.90
          for (var i = 0; i < flakes.length; i++) {
            var f = flakes[i]
            var a = Math.min(0.85, f.baseAlpha * alphaScale)
            ctx.beginPath()
            ctx.arc(f.x, f.y, f.r, 0, Math.PI * 2)
            // Candlelit Snow (#f5ede0) with occasional subtle Hearth Gold (#e5a147) glint
            ctx.fillStyle = f.warm
              ? "rgba(229, 161, 71, " + (a * 0.75).toFixed(3) + ")"
              : "rgba(245, 237, 224, " + a.toFixed(3) + ")"
            ctx.fill()
          }
        }
      }
    }
  }
}
