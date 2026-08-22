import QtQuick
import QtQuick.Shapes
import QtQuick.Layouts
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import "../"

Scope {
	id: root

	property bool open: false

	IpcHandler {
		target: "powermenu"
		function toggle(): void { root.open = !root.open; ModuleInfo.pmenuOpen = root.open }
		function open(): void { root.open = true; ModuleInfo.pmenuOpen = root.open }
		function close(): void { root.open = false; ModuleInfo.pmenuOpen = root.open }
	}

	PanelWindow {
		id: menu

		// WlrLayershell.keyboardFocus: root.open ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None

		property int cornerSize: ModuleInfo.cornerSize
		property int buttonSize: ModuleInfo.pmenuButtonSize
		property int buttonSpacing: ModuleInfo.pmenuButtonSpacing
		property int buttonRadius: ModuleInfo.pmenuButtonRadius
		property int padding: ModuleInfo.pmenuPadding

		// visible: root.open

		anchors {
			// top: true
			// bottom: true
			right: true
		}

		WlrLayershell.layer: WlrLayer.Overlay

		color: "transparent"
		implicitWidth: ModuleInfo.pmenuWidth
		implicitHeight: ModuleInfo.pmenuHeight
		exclusiveZone: -1
		margins.right: root.open ? 4 : -menu.width
		// margins.right: 4

		// Opening
		NumberAnimation on margins.right {
			from: -menu.width
			to: 4
			running: root.open
			duration: 200
			easing.type: Easing.InExpo
		}
		// Closing
		NumberAnimation on margins.right {
			from: 4
			to: -menu.width
			running: !root.open
			duration: 200
			easing.type: Easing.OutExpo
		}

		ColumnLayout {
			anchors.centerIn: parent
			spacing: menu.buttonSpacing

			Repeater {
				model: [
					{ icon: "", cmd: ["echo Lock"] },
					{ icon: "󰗼", cmd: ["sh", "-c", "loginctl terminate-user $USER"] },
					{ icon: "", cmd: ["sh", "-c", "systemctl poweroff"] },
					{ icon: "", cmd: ["sh", "-c", "systemctl reboot"] },
					{ icon: "", cmd: ["sh", "-c", "systemctl hibernate"] },
				]

				Rectangle {
					required property var modelData

					width: menu.buttonSize
					height: menu.buttonSize
					radius: menu.buttonRadius

					Text {
						anchors.centerIn: parent
						text: modelData.icon
						font {
							family: "JetbrainsMono Nerd Font"
							pixelSize: 28
						}
					}

					MouseArea {
						anchors.fill: parent
						onClicked: {
							Quickshell.execDetached(modelData.cmd)
							root.open = false
							ModuleInfo.pmenuOpen = false
						}
					}
				}
			}
		}

	}
}
