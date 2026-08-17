import QtQuick
import QtQuick.Effects
import QtQuick.Shapes
import Quickshell
import "../"

Scope {
	id: root

	Variants {
		model: Quickshell.screens

		PanelWindow {
			required property var modelData
			screen: modelData

			id: bezel

			anchors {
				right: true
				left: true
				bottom: true
			}

			color: "transparent"

			implicitHeight: 500
			exclusiveZone: ModuleInfo.bezelWidth

			mask: Region {
				item: effector
				intersection: Intersection.Subtract
			}
			Rectangle {
				id: back
				anchors.fill: parent
				color: "transparent"
				visible: false
			}
			MultiEffect {
				id: effector
				anchors.fill: parent
				source: back
				maskEnabled: true
				maskInverted: true
				maskSource: meshShape
			}
			MultiEffect {
				anchors.fill: parent
				shadowEnabled: true
				source: effector
			}

			Shape {
				id: meshShape
				anchors.fill: parent
				layer.enabled: true
				visible: true
				antialiasing: true

				ShapePath {
					id: path
					fillColor: "black"
					strokeColor: "red"
					strokeWidth: 0

					property int bezelWidth: ModuleInfo.bezelWidth
					property int mWidth: ModuleInfo.launcherTotalWidth
					property int mHeight: ModuleInfo.launcherOpen ? ModuleInfo.launcherTotalHeight : 0
					property int cornerSizeY: ModuleInfo.launcherOpen ? ModuleInfo.cornerSize : 0
					property int cornerSizeX: ModuleInfo.cornerSize
					property int openingDuration: 200
					property int closingDuration: 200

					// Opening width
					NumberAnimation on mHeight {
						from: 0; to: ModuleInfo.launcherTotalHeight
						running: ModuleInfo.launcherOpen
						duration: path.openingDuration
						easing.type: Easing.OutQuad
					}
					// Closing width
					NumberAnimation on mHeight {
						from: ModuleInfo.launcherTotalHeight; to: 0
						running: !ModuleInfo.launcherOpen
						duration: path.closingDuration
						easing.type: Easing.InQuad
					}
					// Opening corner
					NumberAnimation on cornerSizeY {
						from: 0; to: ModuleInfo.cornerSize
						running: ModuleInfo.launcherOpen
						duration: path.openingDuration
						easing.type: Easing.OutExpo
					}
					// Closing corner
					NumberAnimation on cornerSizeY {
						from: ModuleInfo.cornerSize; to: 0
						running: !ModuleInfo.launcherOpen
						duration: path.closingDuration
						easing.type: Easing.InExpo
					}

					startX: 0
					startY: bezel.height

					PathLine {
						relativeX: 0
						relativeY: -path.bezelWidth
					}
					PathLine {
						relativeX: (bezel.width / 2) - (path.mWidth / 2) - (2 * path.cornerSizeX)
						relativeY: 0
					}
					PathArc {
						relativeX: path.cornerSizeX
						relativeY: -path.cornerSizeY
						radiusX: path.cornerSizeX
						radiusY: path.cornerSizeY
						direction: PathArc.Counterclockwise
					}
					PathLine {
						relativeX: 0
						relativeY: -(path.mHeight - 2 * path.cornerSizeY)
					}
					PathArc {
						relativeX: path.cornerSizeX
						relativeY: -path.cornerSizeY
						radiusX: path.cornerSizeX
						radiusY: path.cornerSizeY
						direction: PathArc.Clockwise
					}
					PathLine {
						relativeX: (path.mWidth) - (2 * path.cornerSizeX)
						relativeY: 0
					}
					PathArc {
						relativeX: path.cornerSizeX
						relativeY: path.cornerSizeY
						radiusX: path.cornerSizeX
						radiusY: path.cornerSizeY
						direction: PathArc.Clockwise
					}
					PathLine {
						relativeX: 0
						relativeY: (path.mHeight - 2 * path.cornerSizeY)
					}
					PathArc {
						relativeX: path.cornerSizeX
						relativeY: path.cornerSizeY
						radiusX: path.cornerSizeX
						radiusY: path.cornerSizeY
						direction: PathArc.Counterclockwise
					}
					PathLine {
						relativeX: bezel.width
						relativeY: 0
					}
					PathLine {
						relativeX: 0
						relativeY: path.bezelWidth
					}
					PathLine {
						x: 0
						relativeY: 0
					}
					PathLine {
						relativeX: 0
						relativeY: -path.bezelWidth
					}
				}
			}
		}
	}
}
