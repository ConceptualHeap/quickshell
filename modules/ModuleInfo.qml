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
	// property int launcherHeight: 384
	property int launcherTotalWidth: launcherWidth + launcherPadding * 2
	property int launcherTotalHeight: launcherHeight + launcherPadding

	property int launcherSearchWidth: 256 + 128
	property int launcherSearchHeight: 64
	property int launcherSpacingPrimary: 8
	property int launcherSpacingSecondary: 4
	property int launcherResultHeight: 48
	property int launcherMaxResults: 7
	property int launcherWidth: launcherSearchWidth + (launcherPadding * 2)
	property int launcherHeight: launcherSearchHeight + (launcherPadding * 2) + ((launcherMaxResults - 1) * launcherResultHeight) + launcherSpacingPrimary + ((launcherMaxResults - 4) * launcherSpacingSecondary)
}
