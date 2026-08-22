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

			/*
			Shape {
				id: cutout
				anchors.fill: parent
				layer.enabled: true
				visible: false
				antialiasing: true

				ShapePath {
					id: path
					fillColor: "white"
					strokeColor: "white"
					strokeWidth: 1

					property int width: underlay.width
					property int height: underlay.height
					property int barWidth: ModuleInfo.barWidth
					property int bezelWidth: ModuleInfo.bezelWidth

					property int cornerSize: ModuleInfo.cornerSize

					property int openingDuration: 200
					property int closingDuration: 200

					// bottom module
					property bool bOpen: ModuleInfo.launcherOpen
					property int bWidth: ModuleInfo.launcherTotalWidth
					property int bHeight
					property int bCornerSizeX: ModuleInfo.cornerSize
					property int bCornerSizeY: ModuleInfo.cornerSize
					// Opening width
					NumberAnimation on bHeight {
						from: 0; to: ModuleInfo.launcherTotalHeight
						running: path.bOpen
						duration: path.openingDuration
						easing.type: Easing.OutQuad
					}
					// Closing width
					NumberAnimation on bHeight {
						from: ModuleInfo.launcherTotalHeight; to: 0
						running: !path.bOpen
						duration: path.closingDuration
						easing.type: Easing.InQuad
					}
					// Opening corner
					NumberAnimation on bCornerSizeY {
						from: 0; to: path.cornerSize
						running: path.bOpen
						duration: path.openingDuration
						easing.type: Easing.OutExpo
					}
					// Closing corner
					NumberAnimation on bCornerSizeY {
						from: path.cornerSize; to: 0
						running: !path.bOpen
						duration: path.closingDuration
						easing.type: Easing.InExpo
					}

					// right module
					property bool rOpen: ModuleInfo.pmenuOpen
					property int rWidth
					property int rHeight: ModuleInfo.pmenuHeight
					property int rCornerSizeX: ModuleInfo.cornerSize
					property int rCornerSizeY: ModuleInfo.cornerSize
					// Opening width
					NumberAnimation on rWidth {
						from: 0; to: ModuleInfo.pmenuWidth
						running: ModuleInfo.pmenuOpen
						duration: path.openingDuration
						easing.type: Easing.OutQuad
					}
					// Closing width
					NumberAnimation on rWidth {
						from: ModuleInfo.pmenuWidth; to: 0
						running: !ModuleInfo.pmenuOpen
						duration: path.closingDuration
						easing.type: Easing.InQuad
					}
					// Opening corner
					NumberAnimation on rCornerSizeX {
						from: 0; to: path.cornerSize
						running: path.rOpen
						duration: path.openingDuration
						easing.type: Easing.OutExpo
					}
					// Closing corner
					NumberAnimation on rCornerSizeX {
						from: path.cornerSize; to: 0
						running: !path.rOpen
						duration: path.closingDuration
						easing.type: Easing.InExpo
					}

					startX: path.barWidth + path.cornerSize
					startY: path.bezelWidth

					// TOP-LEFT
					PathArc {
						relativeX: -path.cornerSize
						relativeY: path.cornerSize
						radiusX: path.cornerSize
						radiusY: path.cornerSize
						direction: PathArc.Counterclockwise
					}
					// LEFT
					PathLine {
						relativeX: 0
						y: path.height - path.bezelWidth - path.cornerSize
					}
					// BOTTOM-LEFT
					PathArc {
						relativeX: path.cornerSize
						relativeY: path.cornerSize
						radiusX: path.cornerSize
						radiusY: path.cornerSize
						direction: PathArc.Counterclockwise
					}
					// BOTTOM
					PathLine {
						x: (path.width / 2) - (path.bWidth / 2) - (2 * path.bCornerSizeX) + (path.barWidth / 2)
						relativeY: 0
					}
					PathArc {
						relativeX: path.bCornerSizeX
						relativeY: -path.bCornerSizeY
						radiusX: path.bCornerSizeX
						radiusY: path.bCornerSizeY
						direction: PathArc.Counterclockwise
					}
					PathLine {
						relativeX: 0
						relativeY: -(path.bHeight - 2 * path.bCornerSizeY)
					}
					PathArc {
						relativeX: path.bCornerSizeX
						relativeY: -path.bCornerSizeY
						radiusX: path.bCornerSizeX
						radiusY: path.bCornerSizeY
						direction: PathArc.Clockwise
					}
					PathLine {
						relativeX: (path.bWidth) - (2 * path.bCornerSizeX)
						relativeY: 0
					}
					PathArc {
						relativeX: path.bCornerSizeX
						relativeY: path.bCornerSizeY
						radiusX: path.bCornerSizeX
						radiusY: path.bCornerSizeY
						direction: PathArc.Clockwise
					}
					PathLine {
						relativeX: 0
						relativeY: (path.bHeight - 2 * path.bCornerSizeY)
					}
					PathArc {
						relativeX: path.bCornerSizeX
						relativeY: path.bCornerSizeY
						radiusX: path.bCornerSizeX
						radiusY: path.bCornerSizeY
						direction: PathArc.Counterclockwise
					}
					// BOTTOM-RIGHT
					PathLine {
						x: path.width - path.bezelWidth - path.cornerSize
						relativeY: 0
					}
					PathArc {
						relativeX: path.cornerSize
						relativeY: -path.cornerSize
						radiusX: path.cornerSize
						radiusY: path.cornerSize
						direction: PathArc.Counterclockwise
					}
					// RIGHT
					PathLine {
						relativeX: 0
						y: (path.height / 2) + (path.rHeight / 2)
					}
					PathArc {
						relativeX: -path.rCornerSizeX
						relativeY: -path.rCornerSizeY
						radiusX: path.rCornerSizeX
						radiusY: path.rCornerSizeY
						direction: PathArc.Counterclockwise
					}
					PathLine {
						relativeX: -(path.rWidth - 2 * path.rCornerSizeX)
						relativeY: 0
					}
					PathArc {
						relativeX: -path.rCornerSizeX
						relativeY: -path.rCornerSizeY
						radiusX: path.rCornerSizeX
						radiusY: path.rCornerSizeY
						direction: PathArc.Clockwise
					}
					PathLine {
						relativeX: 0
						relativeY: -(path.rHeight - 4 * path.rCornerSizeY)
					}
					PathArc {
						relativeX: path.rCornerSizeX
						relativeY: -path.rCornerSizeY
						radiusX: path.rCornerSizeX
						radiusY: path.rCornerSizeY
						direction: PathArc.Clockwise
					}
					PathLine {
						relativeX: (path.rWidth - 2 * path.rCornerSizeX)
						relativeY: 0
					}
					PathArc {
						relativeX: path.rCornerSizeX
						relativeY: -path.rCornerSizeY
						radiusX: path.rCornerSizeX
						radiusY: path.rCornerSizeY
						direction: PathArc.Counterclockwise
					}
					// TOP-RIGHT
					PathLine {
						relativeX: 0
						y: path.bezelWidth + path.cornerSize
					}
					PathArc {
						relativeX: -path.cornerSize
						relativeY: -path.cornerSize
						radiusX: path.cornerSize
						radiusY: path.cornerSize
						direction: PathArc.Counterclockwise
					}
					// TOP
					PathLine {
						x: path.barWidth + path.cornerSize
						y: path.bezelWidth
					}

					// TOP-LEFT
				}
			}
			*/
		}
	}
}
