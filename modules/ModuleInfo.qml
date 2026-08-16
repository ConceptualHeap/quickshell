pragma Singleton

import QtQuick
import Quickshell

Singleton {
	// Global
	property int cornerSize: 12
	property int bezelWidth: 4

	// Powermenu
	property bool pmenuOpen: false
	property int pmenuButtonSize: 64
	property int pmenuButtonSpacing: 8
	property int pmenuButtonRadius: 8
	property int pmenuPadding: 32
	property int pmenuWidth: pmenuButtonSize + pmenuPadding
	property int pmenuHeight: (pmenuButtonSize * 5) + (pmenuButtonSpacing * 4) + pmenuPadding + (2 * cornerSize)

}
