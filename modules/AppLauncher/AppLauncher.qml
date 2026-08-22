import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Widgets
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "../"

Scope {
	id: root

	property bool open: false

	IpcHandler {
		target: "applauncher"
		function toggle(): void {
			root.toggle()
		}
	}

	property int selectedIndex: 0

	ScriptModel {
		id: filteredApps
		objectProp: "id"
		values: {
			const all = [ ...DesktopEntries.applications.values ]
			const query = searchInput.text.trim().toLowerCase()
			if (query === "") return all.sort((a, b) => a.name.localeCompare(b.name))
			return all.filter(d =>
				(d.name && d.name.toLowerCase().includes(query)) ||
				(d.genericName && d.genericName.toLowerCase().includes(query)) ||
				(d.keywords && d.keywords.some(k => k.toLowerCase().includes(query))) ||
				(d.categories && d.categories.some(c => c.toLowerCase().includes(query)))
			).sort((a, b) => {
				const an = a.name.toLowerCase()
				const bn = b.name.toLowerCase()
				const aStarts = an.startsWith(query)
				const bStarts = bn.startsWith(query)
				if (aStarts && !bStarts) return -1
				if (!aStarts && bStarts) return 1
				return an.localeCompare(bn)
			})
		}
	}

	function toggle(): void {
		root.open = !root.open
		ModuleInfo.launcherOpen = root.open
		if (root.open) {
			searchInput.text = ""
			root.selectedIndex = 0
		}
	}
	function launchApp(entry) {
		entry.execute()
		root.toggle()
	}

	PanelWindow {
		id: launcher
		focusable: true
		color: "transparent"

		WlrLayershell.layer: WlrLayer.Overlay
		WlrLayershell.keyboardFocus: root.open ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None
		// WlrLayershell.namespace: "qs-applauncher"

		// exclusionMode: ExclusionMode.Ignore
		exclusiveZone: -1

		implicitHeight: 384
		implicitWidth: 512

		anchors {
			top: false
			bottom: true
			left: false
			right: false
		}

		margins.bottom: root.open ? ModuleInfo.bezelWidth : -launcher.implicitHeight

		// Opening
		NumberAnimation on margins.bottom {
			from: -launcher.width
			to: 4
			running: root.open
			duration: 100
			easing.type: Easing.InExpo
		}
		// Closing
		NumberAnimation on margins.bottom {
			from: 4
			to: -launcher.width
			running: !root.open
			duration: 100
			easing.type: Easing.OutExpo
		}

		ColumnLayout {
			anchors.fill: parent
			spacing: 8

			/*
			Text {
				text: " Application"
				color: "white"
				font {
					family: "JetbrainsMono Nerd Font"
					pixelSize: 14
				}
			}
			*/

			// Search Bar
			Rectangle {
				id: searchBar
				Layout.fillWidth: true
				height: 64
				color: "black"
				radius: 8
				border {
					color: "white"
					width: 2
				}

				TextInput {
					id: searchInput
					Layout.fillWidth: true
					Layout.alignment: Qt.AlignVCenter
					anchors {
						centerIn: parent
					}
					color: "white"
					font {
						family: "JetbrainsMono Nerd Font"
						pixelSize: 16
					}
					focus: true
					cursorDelegate: Rectangle {
						visible: false
					}

					// Placeholder text
					/*
					Text {
						anchors.fill: parent
						text: "Type to search..."
						visible: !parent.text && !parent.activeFocus
						verticalAlignment: Text.AlignVCenter
						font: parent.font
						color: "white"
					}
					*/

					Keys.onEscapePressed: root.toggle()

					onTextChanged: root.selectedIndex = 0 // text === "" ? -1 : 0

					Keys.onPressed: event => {
						if (event.key === Qt.Key_Down) {
							event.accepted = true
							root.selectedIndex = Math.min(root.selectedIndex + 1, resultList.count - 1)
							resultList.positionViewAtIndex(root.selectedIndex, ListView.Contain)
						}
						else if (event.key === Qt.Key_Up) {
							event.accepted = true
							root.selectedIndex = Math.max(root.selectedIndex - 1, 0)
							resultList.positionViewAtIndex(root.selectedIndex, ListView.contain)
						}
						else if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter) {
							event.accepted = true
							if (root.selectedIndex >= 0) {
								const entry = filteredApps.values[root.selectedIndex]
								if (entry) root.launchApp(entry)
							}
						}
						else if (event.key === Qt.Key_Tab) {
							event.accepted = true
							root.selectedIndex = Math.min(root.selectedIndex + 1, resultList.count - 1)
							resultList.positionViewAtIndex(root.selectedIndex, ListView.Contain)
						}
					}
				}
			}

			// Results count
			/*
			Text {
				text: resultList.count + " application" + (resultList.count === 1 ? "" : "s")
				color: "white"
				font {
					family: "JetbrainsMono Nerd Font"
					pixelSize: 12
				}
			}
			*/

			// App list
			ListView {
				id: resultList
				Layout.fillWidth: true
				Layout.fillHeight: true
				model: filteredApps
				clip: true
				boundsBehavior: Flickable.StopAtBounds
				currentIndex: root.selectedIndex
				highlightMoveDuration: 150
				highlightMoveVelocity: -1
				Layout.leftMargin: 8
				Layout.rightMargin: 8
				spacing: 4

				/*
				highlight: Rectangle {
					color: "black"
					visible: root.selectedIndex >= 0

					Rectangle {
						width: 3
						height: 24
						radius: 2
						color: "white"
						anchors.left: parent.left
						anchors.leftMargin: 2
						anchors.verticalCenter: parent.verticalCenter
					}
				}
				*/

				delegate: Rectangle {
					id: delegateRoot
					required property var modelData
					required property int index

					// Layout.alignment: Qt.AlignHCenter
					width: resultList.width
					height: 48
					radius: 8
					color: root.selectedIndex == index ? "black" : "transparent"
					border {
						color: "white"
						width: root.selectedIndex == index ? 1 : 0
					}

					RowLayout {
						anchors.fill: parent
						spacing: 4

						// Selected
						Rectangle {
							width: 3
							height: 24
							radius: 2
							color: "white"
							// color: root.selectedIndex == index ? "white" : "transparent"
							Layout.leftMargin: 8
							visible: root.selectedIndex == index
						}

						// App icon
						Item {
							width: 28
							height: 28
							Layout.alignment: Qt.AlignVCenter

							IconImage {
								anchors.fill: parent
								source: Quickshell.iconPath(delegateRoot.modelData.icon ?? "", true)
								visible: (delegateRoot.modelData.icon ?? "") !== ""
							}
							// Fallback icon
							Text {
								anchors.centerIn: parent
								text: ""
								color: "white"
								font.pixelSize: 20
								font.family: "JetbrainsMono Nerd Font"
								visible: (delegateRoot.modelData.icon ?? "") === ""
							}
						}

						// App info
						ColumnLayout {
							Layout.fillWidth: true
							Layout.alignment: Qt.AlignVCenter

							Text {
								text: delegateRoot.modelData.name ?? ""
								color: "white"
								font.pixelSize: 16
								font.family: "JetbrainsMono Nerd Font"
								font.bold: root.selectedIndex == index
								elide: Text.ElideRight
								Layout.fillWidth: true
							}
						}
					}
				}
			}
		}
	}
}
