import QtQuick
import Quickshell

Scope {
	id: root

	Variants {
		model: Quickshell.screens

		PanelWindow {
			required property var modelData
			screen: modelData

			id: bottomBezel

			implicitHeight: 4

			color: "black"

			anchors {
				bottom: true;
				left: true;
				right: true;
			}
		}
	}
}
