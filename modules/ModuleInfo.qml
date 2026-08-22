pragma Singleton

import QtQuick
import Quickshell

Singleton {
	// Global
	property int cornerSize: 16
	property int bezelWidth: 4

	// Bar
	property int barWidth: 36

	// Powermenu
	property bool pmenuOpen: false
	property int pmenuButtonSize: 64
	property int pmenuButtonSpacing: 8
	property int pmenuButtonRadius: 8
	property int pmenuPadding: 32
	property int pmenuWidth: pmenuButtonSize + pmenuPadding
	property int pmenuHeight: (pmenuButtonSize * 5) + (pmenuButtonSpacing * 4) + pmenuPadding + (2 * cornerSize)

	// Applauncher
	property bool launcherOpen: false
	property int launcherPadding: 32
	property int launcherWidth: 512
	property int launcherHeight: 384
	property int launcherTotalWidth: launcherWidth + launcherPadding * 2
	property int launcherTotalHeight: launcherHeight + launcherPadding
}
