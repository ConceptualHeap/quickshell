pragma Singleton

import Quickshell
import QtQuick

Singleton {
	id: root

	readonly property string dateString: Qt.formatDateTime(clock.date, "ddd d MMM")

	readonly property string timeString: Qt.formatDateTime(clock.date, "ddd hh:mm")

	SystemClock {
		id: clock
		precision: SystemClock.Seconds
	}
}
