import QtQuick
import Quickshell
import "../"

Variants {
	id: root

	model: Quickshell.screens

	required property bool topAnchor
	required property bool bottomAnchor
	required property bool leftAnchor
	required property bool rightAnchor

	PanelWindow {
		required property var modelData
		screen: modelData

		id: topBezel
		anchors {
			top: root.topAnchor
			bottom: root.bottomAnchor
			left: root.leftAnchor
			right: root.rightAnchor
		}

		implicitHeight: root.leftAnchor && root.rightAnchor ? ModuleInfo.bezelWidth : 0
		implicitWidth: root.topAnchor && root.bottomAnchor ? ModuleInfo.bezelWidth : 0

		color: "transparent"
	}
}
