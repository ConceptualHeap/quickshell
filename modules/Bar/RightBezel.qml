import QtQuick
import Quickshell
import QtQuick.Shapes
import QtQuick.Effects
import "../"

Scope {
	id: root

	Variants {
		model: Quickshell.screens

		PanelWindow {
			required property var modelData
			screen: modelData

			id: rightBezel

			anchors {
				right: true
				top: true
				bottom: true
			}

			color: "transparent"

			implicitWidth: 500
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
					property int pmenuWidth: ModuleInfo.pmenuOpen ? ModuleInfo.pmenuWidth : 0
					property int pmenuHeight: ModuleInfo.pmenuHeight
					property int cornerSizeX: ModuleInfo.pmenuOpen ? ModuleInfo.cornerSize : 0
					property int cornerSizeY: ModuleInfo.cornerSize // ModuleInfo.pmenuOpen ? ModuleInfo.cornerSize : 0
					property int openingDuration: 200
					property int closingDuration: 200

					// property bool cornerAnim: false

					// Opening width
					NumberAnimation on pmenuWidth {
						from: 0; to: ModuleInfo.pmenuWidth
						running: ModuleInfo.pmenuOpen
						duration: path.openingDuration
					}
					// Closing width
					NumberAnimation on pmenuWidth {
						from: ModuleInfo.pmenuWidth; to: 0
						running: !ModuleInfo.pmenuOpen
						duration: path.closingDuration
						// onFinished: path.cornerAnim = true
					}
					// Opening corner
					NumberAnimation on cornerSizeX {
						from: 0; to: ModuleInfo.cornerSize
						running: ModuleInfo.pmenuOpen
						duration: path.openingDuration
						easing.type: Easing.OutExpo
					}
					// Closing corner
					NumberAnimation on cornerSizeX {
						from: ModuleInfo.cornerSize; to: 0
						// running: path.cornerAnim
						// onFinished: path.cornerAnim = false
						running: !ModuleInfo.pmenuOpen
						duration: path.closingDuration
						easing.type: Easing.InExpo
					}

					startX: rightBezel.width
					startY: 0

					PathLine {
						relativeX: 0
						relativeY: rightBezel.height
					}
					PathLine {
						relativeX: -path.bezelWidth
						relativeY: 0
					}

					// -----------------------------------------------------------
					PathLine {
						relativeX: 0
						y: (rightBezel.screen.height / 2) + (path.pmenuHeight / 2)
					}
					PathArc {
						relativeX: -path.cornerSizeX
						relativeY: -path.cornerSizeY
						radiusX: path.cornerSizeX
						radiusY: path.cornerSizeY
						direction: PathArc.Counterclockwise
					}
					PathLine {
						relativeX: -(path.pmenuWidth - 2 * path.cornerSizeX)
						relativeY: 0
					}
					PathArc {
						relativeX: -path.cornerSizeX
						relativeY: -path.cornerSizeY
						radiusX: path.cornerSizeX
						radiusY: path.cornerSizeY
						direction: PathArc.Clockwise
					}
					PathLine {
						relativeX: 0
						relativeY: -(path.pmenuHeight - 4 * path.cornerSizeY)
					}
					PathArc {
						relativeX: path.cornerSizeX
						relativeY: -path.cornerSizeY
						radiusX: path.cornerSizeX
						radiusY: path.cornerSizeY
						direction: PathArc.Clockwise
					}
					PathLine {
						relativeX: (path.pmenuWidth - 2 * path.cornerSizeX)
						relativeY: 0
					}
					PathArc {
						relativeX: path.cornerSizeX
						relativeY: -path.cornerSizeY
						radiusX: path.cornerSizeX
						radiusY: path.cornerSizeY
						direction: PathArc.Counterclockwise
					}
					// -----------------------------------------------------------

					PathLine {
						relativeX: 0
						y: 0
					}
					PathLine {
						relativeX: path.bezelWidth
						relativeY: 0
					}
				}
			}
		}
	}
}
