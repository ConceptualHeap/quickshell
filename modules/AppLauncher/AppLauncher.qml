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
	property int windowStart: 0
	property int windowEnd: ModuleInfo.launcherMaxResults - 1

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

		implicitWidth: ModuleInfo.launcherWidth // ModuleInfo.launcherSearchWidth + (ModuleInfo.launcherPadding * 2)
		implicitHeight: ModuleInfo.launcherHeight // TODO:

		anchors {
			top: true
			bottom: false
			left: false
			right: false
		}

		margins.top: root.open ? ModuleInfo.bezelWidth : -launcher.implicitHeight

		// Opening
		NumberAnimation on margins.top {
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
			spacing: ModuleInfo.launcherSpacingPrimary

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
				height: ModuleInfo.launcherSearchHeight
				color: "black"
				radius: 8
				border {
					color: "white"
					width: 2
				}

				property int textSize: 16

				Rectangle {
					color: "transparent"
					// width: parent.width - ModuleInfo.launcherSearchHeight / 2
					// height: 18
					// anchors.centerIn: parent
					anchors {
						fill: parent
						topMargin: (parent.height / 2) - (searchBar.textSize - 6)
						leftMargin: parent.height / 3
						rightMargin: parent.height / 3
					}
					border {
						width: 0
						color: "red"
					}

					TextInput {
						id: searchInput
						Layout.fillWidth: true
						color: "white"
						font {
							family: "JetbrainsMono Nerd Font"
							pixelSize: searchBar.textSize
						}
						focus: true
						/*
						cursorDelegate: Rectangle {
						visible: false
						}
						*/

						// Placeholder text
						Text {
							anchors.fill: parent
							text: "Type to search..."
							visible: !parent.text // && !parent.activeFocus
							verticalAlignment: Text.AlignVCenter
							font {
								family: "JetbrainsMono Nerd Font"
								pixelSize: searchBar.textSize
							}
							color: "white"
							opacity: 0.5
						}

						Keys.onEscapePressed: root.toggle()

						onTextChanged: {
							root.selectedIndex = 0 // text === "" ? -1 : 0
							root.windowStart = 0
							root.windowEnd = ModuleInfo.launcherMaxResults - 1
						}

						Keys.onPressed: event => {
							if (event.key === Qt.Key_Down) {
								event.accepted = true
								root.selectedIndex = Math.min(root.selectedIndex + 1, resultList.count - 1)
								if (root.selectedIndex > root.windowEnd) {
									root.windowStart++
									root.windowEnd++
									// root.windowEnd = root.selectedIndex
									// root.windowStart = root.windowEnd - ModuleInfo.launcherMaxResults
								}
								// resultList.positionViewAtIndex(root.selectedIndex, Repeater.Contain)
							}
							else if (event.key === Qt.Key_Up) {
								event.accepted = true
								root.selectedIndex = Math.max(root.selectedIndex - 1, 0)
								if (root.selectedIndex < root.windowStart) {
									root.windowStart--
									root.windowEnd--
								}
								// resultList.positionViewAtIndex(root.selectedIndex, ListView.contain)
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
			}

			// Result List
			Column {
				Layout.fillWidth: true
				Layout.fillHeight: true
				Layout.leftMargin: 4
				Layout.rightMargin: 4
				/*
				color: "transparent"
				border {
					color: "red"
					width: 1
				}
				*/
				spacing: ModuleInfo.launcherSpacingSecondary

				Repeater {
					id: resultList
					model: filteredApps// .values.slice(root.windowStart, root.windowEnd)
					Rectangle {
						id: delegateRoot
						required property var modelData
						required property var index

						property bool selected: root.selectedIndex == index

						visible: index >= root.windowStart && index <= root.windowEnd ? true : false

						width: parent.width
						height: selected ? ModuleInfo.launcherResultHeight + 4 : ModuleInfo.launcherResultHeight
						radius: 8

						color: selected ? "white" : "transparent"

						RowLayout {
							anchors.fill: parent
							spacing: 12

							// Selected
							Rectangle {
								width: 3
								height: 24
								radius: 2
								color: "black"
								// color: root.selectedIndex == index ? "white" : "transparent"
								Layout.leftMargin: 12
								visible: root.selectedIndex == index
							}

							// App info
							ColumnLayout {
								Layout.fillWidth: true
								Layout.alignment: Qt.AlignVCenter

								Text {
									text: delegateRoot.modelData.name ?? ""
									color: selected ? "black" : "white"
									font.pixelSize: 16
									font.family: "JetbrainsMono Nerd Font"
									font.bold: selected
									elide: Text.ElideRight
									Layout.fillWidth: true

									property int diff: root.selectedIndex - delegateRoot.index < 0 ?
										delegateRoot.index - root.selectedIndex :
										root.selectedIndex - delegateRoot.index

									opacity: diff == 0 ? 1 : 1 - diff / ModuleInfo.launcherMaxResults
								}
							}
						}
					}
				}
			}
		}
	}
}
