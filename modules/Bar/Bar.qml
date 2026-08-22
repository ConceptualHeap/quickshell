import QtQuick
import QtQuick.Shapes
import Quickshell
import Quickshell.Wayland
import QtQuick.Layouts
import Quickshell.Hyprland
import "../"

Scope {
	id: root

	Variants {
		model: Quickshell.screens

		PanelWindow {
			required property var modelData
			screen: modelData

			id: bar
			anchors {
				top: true
				bottom: true
				left: true
				right: false
			}

			WlrLayershell.layer: WlrLayer.Overlay

			property int barWidth: ModuleInfo.barWidth
			// property int cornerSize: 12
			// property color barColor: "black"
			// property int bezelWidth: 4

			anchors {
				top: true
				bottom: true
				left: true
				right: false
			}
			implicitWidth: barWidth
			color: "transparent"

			mask: Region {
				item: Rectangle {
					x: 0
					y: 0
					width: bar.barWidth
					height: bar.height
				}
			}

			/*
			Shape {
				anchors.fill: parent
				antialiasing: true

				ShapePath {
					fillColor: bar.barColor
					strokeWidth: 0
					strokeColor: "red"

					startX: 0
					startY: 0

					PathLine {
						relativeX: bar.barWidth//  + bar.cornerSize
						relativeY: 0
					}

					PathLine { relativeX: 0; relativeY: bar.height }

					PathLine { x: 0; relativeY: 0 }
					PathLine { x: 0; y: 0 }
				}
			}
			*/

			Item {
				width: bar.barWidth
				height: parent.height
				anchors {
					top: parent.top
					bottom: parent.bottom
					left: parent.left
				}
				// anchors.fill: parent;

				// Top Section
				Column {
					id: topSection
					anchors.top: parent.top
					anchors.horizontalCenter: parent.horizontalCenter
					spacing: 8
					anchors.topMargin: 4

					// Arch Button
					Rectangle {
						id: archButton
						height: 28
						width: 28
						radius: 4
						Text {
							anchors.horizontalCenter: parent.horizontalCenter
							anchors.verticalCenter: parent.verticalCenter
							text: "󰣇"
							font {
								family: "JetbrainsMono Nerd Font"
								pixelSize: 24
							}
						}
						MouseArea {
							anchors.fill: parent
							onClicked: Quickshell.execDetached(["sh", "-c", "qs ipc call applauncher toggle"])
						}
					}
					// Workspaces
					Column {
						id: workspaces
						spacing: 4
						anchors.horizontalCenter: parent.horizontalCenter
						Repeater {
							model: 7
							Rectangle {
								id: workspace
								required property var index

								property var ws: Hyprland.focusedWorkspace
								property var active: ws && ws.id == index + 1

								width: 14
								height: active ? width * 4 : width
								radius: 12
								color: "transparent"
								border {
									width: 2
									color: "#ffffff"
								}

								Behavior on height { NumberAnimation { duration: 50 } }

								MouseArea {
									width: workspace.width
									height: workspace.height
									onClicked: Quickshell.execDetached([
										"sh",
										"-c",
										"hyprctl dispatch 'hl.dsp.focus({workspace=" + (index + 1) + "})'"
									])
								}
							}
						}
					}
				}
				// Middle Section
				Column {
					id: middleSection
					anchors.centerIn: parent
					spacing: 8
					Text {
						id: application
						anchors.horizontalCenter: parent.horizontalCenter
						anchors.verticalCenter: parent.verticalCenter
						text: Hyprland.activeToplevel && Hyprland.activeToplevel.workspace.id == Hyprland.focusedWorkspace.id ?
							Hyprland.activeToplevel.wayland.appId : "Desktop"
						rotation: 270
						color: "white"
						font {
							family: "JetbrainsMono Nerd Font"
							pixelSize: 16
						}
					}
				}
				// End Section
				Column {
					id: endSection
					anchors.bottom: parent.bottom
					anchors.horizontalCenter: parent.horizontalCenter
					spacing: 8
					anchors.bottomMargin: (clockLabel.implicitWidth / 2) + 4
					Layout.alignment: Qt.AlignHCenter

					Text {
						id: clockLabel
						property var str: Time.timeString
						text: str
						rotation: 270
						color: "white"
						font {
							family: "JetbrainsMono Nerd Font"
							pixelSize: 14
						}
						MouseArea {
							width: clockLabel.width
							height: clockLabel.height
							onClicked: clockLabel.str = (clockLabel.str == Time.timeString ? Time.dateString : Time.timeString)
						}
					}
				}
			}
		}
	}

	Bezel {
		topAnchor: true
		bottomAnchor: false
		leftAnchor: true
		rightAnchor: true
	}
	Bezel {
		topAnchor: false
		bottomAnchor: true
		leftAnchor: true
		rightAnchor: true
	}
	Bezel {
		topAnchor: true
		bottomAnchor: true
		leftAnchor: false
		rightAnchor: true
	}
}
