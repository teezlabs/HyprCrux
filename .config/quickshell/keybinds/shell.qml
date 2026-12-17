// Standalone keybind cheat-sheet popup, launched with `qs -c keybinds`.
// Bound to SUPER + / in ~/.config/hypr/keybinds.lua.

import QtQuick
import QtQuick.Controls
import Quickshell
import Quickshell.Io
import Quickshell.Wayland

ShellRoot {
  PanelWindow {
    id: root

    anchors.top: true
      anchors.left: true
      anchors.right: true
      anchors.bottom: true
      color: "transparent"

      WlrLayershell.layer: WlrLayer.Overlay
      WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive
      WlrLayershell.namespace: "keybinds-popup"
      WlrLayershell.exclusionMode: ExclusionMode.Ignore

      // ---- palette ----
      readonly property color cSurface: colorsData.mSurface
      readonly property color cSurfaceVariant: colorsData.mSurfaceVariant
      readonly property color cOutline: colorsData.mOutline
      readonly property color cText: colorsData.mOnSurface
      readonly property color cSubtext: colorsData.mOnSurfaceVariant
      readonly property color cPrimary: colorsData.mPrimary
      readonly property color cOnPrimary: colorsData.mOnPrimary

      QtObject {
        id: colorsData
        property color mPrimary: "#e76965"
        property color mOnPrimary: "#251918"
        property color mSurface: "#291514"
        property color mOnSurface: "#f3f2f2"
        property color mSurfaceVariant: "#452221"
        property color mOnSurfaceVariant: "#b6afaf"
        property color mOutline: "#756161"
      }

      readonly property var sections: [
        { title: "crux", items: [
          { key: "SUPER A", desc: "App launcher" },
          { key: "SUPER S", desc: "Control center" },
          { key: "SUPER ,", desc: "Settings" },
        ]},
        { title: "Apps / Actions", items: [
          { key: "SUPER T", desc: "Terminal" },
          { key: "SUPER E", desc: "File manager" },
          { key: "SUPER F", desc: "Browser" },
          { key: "SUPER D", desc: "Discord" },
          { key: "SUPER SHIFT E", desc: "Editor (nvim)" },
          { key: "SUPER R", desc: "Toggle dropdown terminal" },
          { key: "SUPER L", desc: "Lock screen" },
          { key: "SUPER W", desc: "Toggle wallpaper" },
          { key: "ALT TAB", desc: "Overview (toggle all)" },
        ]},
        { title: "Window", items: [
          { key: "SUPER Q", desc: "Close window" },
          { key: "SUPER ESCAPE", desc: "Exit Hyprland" },
          { key: "SUPER V", desc: "Toggle floating" },
          { key: "SUPER SHIFT F", desc: "Toggle fullscreen" },
          { key: "SUPER G", desc: "Pin window" },
          { key: "SUPER SHIFT P", desc: "Toggle pseudo-tile" },
          { key: "SUPER J", desc: "Toggle split" },
          { key: "SUPER SHIFT S", desc: "Toggle scratchpad" },
        ]},
        { title: "Focus / Movement", items: [
          { key: "SUPER ←/→/↑/↓", desc: "Focus window" },
          { key: "SUPER SHIFT CTRL ←/→/↑/↓", desc: "Move window" },
          { key: "SUPER CTRL ←", desc: "Consume into column" },
          { key: "SUPER CTRL →", desc: "Expel from column" },
          { key: "SUPER [ / ]", desc: "Move column left/right" },
          { key: "SUPER SHIFT R", desc: "Resize column" },
          { key: "SUPER mouse wheel", desc: "Move column left/right" },
          { key: "SUPER SHIFT mouse wheel", desc: "Prev/next workspace" },
        ]},
        { title: "Workspaces", items: [
          { key: "SUPER 0-9", desc: "Go to workspace" },
          { key: "SUPER SHIFT 0-9", desc: "Move window to workspace" },
          { key: "SUPER ALT 0-9", desc: "Send window to workspace (stay)" },
          { key: "SUPER CTRL ALT ←/→", desc: "Move workspace to relative monitor" },
        ]},
        { title: "Gaps", items: [
          { key: "SUPER SHIFT ↑", desc: "Increase gaps" },
          { key: "SUPER SHIFT ↓", desc: "Decrease gaps" },
          { key: "SUPER SHIFT ←", desc: "Shrink gaps (in)" },
          { key: "SUPER SHIFT →", desc: "Grow gaps (in)" },
        ]},
        { title: "Screenshots", items: [
          { key: "SUPER P", desc: "Screenshot (region)" },
          { key: "SUPER CTRL P", desc: "Screenshot (freeze)" },
          { key: "SUPER ALT P", desc: "Screenshot (monitor)" },
          { key: "Print", desc: "Screenshot (monitor, rishot)" },
          { key: "SHIFT Print", desc: "Screenshot (p mode)" },
        ]},
        { title: "Media / Audio", items: [
          { key: "XF86AudioRaiseVolume", desc: "Volume up" },
          { key: "XF86AudioLowerVolume", desc: "Volume down" },
          { key: "XF86AudioMute", desc: "Mute output" },
          { key: "XF86AudioMicMute", desc: "Mute mic" },
          { key: "XF86AudioPlay/Pause", desc: "Play / pause" },
          { key: "XF86AudioNext/Prev", desc: "Next / previous track" },
          { key: "F11 / F12", desc: "Volume down / up (scripted)" },
          { key: "Brightness Up/Down", desc: "Adjust brightness" },
        ]},
        { title: "Touchpad Gestures", items: [
          { key: "3-finger swipe H", desc: "Scroll columns" },
          { key: "3-finger swipe V", desc: "Switch workspace" },
          { key: "4-finger swipe up", desc: "Toggle overview" },
          { key: "4-finger swipe down", desc: "Toggle scratchpad" },
        ]},
      ]

      // flat, filterable list built from sections + search text
      function buildRows(filter) {
        const f = filter.toLowerCase();
        const rows = [];
        for (const section of sections) {
          const matches = section.items.filter(it =>
            !f || it.key.toLowerCase().includes(f) || it.desc.toLowerCase().includes(f)
          );
          if (matches.length === 0) continue;
          rows.push({ isHeader: true, title: section.title });
          for (const it of matches) rows.push({ isHeader: false, key: it.key, desc: it.desc });
        }
        return rows;
      }

      property var rows: buildRows("")

      Shortcut {
        sequence: "Escape"
        onActivated: Qt.quit()
      }

      // click outside the card closes the popup
      MouseArea {
        anchors.fill: parent
        onClicked: Qt.quit()
      }

      Rectangle {
        id: card
        anchors.centerIn: parent
        width: 640
        height: 700
        radius: 12
        color: root.cSurface
        border.color: root.cPrimary
        border.width: 2

        // absorb clicks so they don't bubble to the outside-closer
        MouseArea { anchors.fill: parent; onClicked: {} }

        Column {
          anchors.fill: parent
          anchors.margins: 16
          spacing: 10

          TextField {
            id: search
            width: parent.width
            placeholderText: "Keybinds (type to filter)"
            focus: true
            color: root.cText
            placeholderTextColor: root.cSubtext
            background: Rectangle {
              radius: 8
              color: root.cSurfaceVariant
              border.color: search.activeFocus ? root.cPrimary : root.cOutline
              border.width: 1
            }
            onTextChanged: root.rows = root.buildRows(text)
            Component.onCompleted: forceActiveFocus()
          }

          ListView {
            id: list
            width: parent.width
            height: parent.height - search.height - parent.spacing
            clip: true
            model: root.rows
            boundsBehavior: Flickable.StopAtBounds
            ScrollBar.vertical: ScrollBar {}

            delegate: Item {
              width: list.width
              height: modelData.isHeader ? 30 : 26

              Text {
                visible: modelData.isHeader
                text: modelData.isHeader ? modelData.title : ""
                color: root.cPrimary
                font.bold: true
                font.pixelSize: 13
                anchors.left: parent.left
                anchors.leftMargin: 2
                anchors.verticalCenter: parent.verticalCenter
              }

              Row {
                visible: !modelData.isHeader
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.leftMargin: 10
                anchors.verticalCenter: parent.verticalCenter
                spacing: 14

                Text {
                  text: modelData.isHeader ? "" : modelData.key
                  color: root.cText
                  font.family: "Departure Mono, monospace"
                  font.pixelSize: 13
                  width: 280
                  elide: Text.ElideRight
                }
                Text {
                  text: modelData.isHeader ? "" : modelData.desc
                  color: root.cSubtext
                  font.pixelSize: 13
                }
              }
            }
          }
        }
      }
    }
  }
