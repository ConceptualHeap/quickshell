import QtQuick
import QtQuick.Effects
import QtQuick.Shapes
import Quickshell
import Quickshell.Wayland
import "../"

Scope {
	id: root

	Variants {
		model: Quickshell.screens

		PanelWindow {
			required property var modelData
			screen: modelData

			id: underlay

			anchors {
				left: true
				right: true
				top: true
				bottom: true
			}

			color: "transparent"
			exclusionMode: ExclusionMode.Ignore

			mask: Region {
				item: effector
				intersection: Intersection.Subtract
			}

			Rectangle {
				id: back
				anchors.fill: parent
				color: "black"
				visible: false
			}
			MultiEffect {
				id: effector
				anchors.fill: parent
				source: back
				maskEnabled: true
				maskInverted: true
				maskSource: cutout
			}
			MultiEffect {
				anchors.fill: parent
				shadowEnabled: true
				shadowBlur: 0.1
				source: effector
			}

			Cutout {
				id: cutout
				anchors.fill: parent
			}

		}
	}
}
