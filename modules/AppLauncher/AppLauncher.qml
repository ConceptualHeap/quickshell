import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Widgets
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Scope {
	id: root

	IpcHandler {
		target: "applauncher"
		function toggle(): void {
			launcher.visible = !launcher.visible
		}
	}

	PanelWindow {
		id: launcher
		visible: false
		focusable: true
		color: "black"

		// WlrLayershell.layer: WlrLayer.Overlay
		// WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive
		// WlrLayershell.namespace: "qs-applauncher"

		// exclusionMode: ExclusionMode.Ignore
		exclusiveZone: -1

		anchors {
			top: false
			bottom: true
			left: false
			right: false
		}

		implicitHeight: 480
		implicitWidth: 580
	}
}
