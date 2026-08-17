import QtQuick
import Quickshell

Scope {
	id: root

	Variants {
		model: Quickshell.screens

		PanelWindow {
			required property var modelData
			screen: modelData

			id: topBezel

			implicitHeight: 4

			color: "black"

			anchors {
				top: true;
				left: true;
				right: true;
			}

			Rectangle {
				anchors.fill: parent
				color: "black"
				border {
					color: "red"
					width: 0
				}
			}
		}
	}
}
