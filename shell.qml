import Quickshell
import "./modules/Bar"
import "./modules/AppLauncher"
import "./modules/Powermenu"
import "./modules/Underlay"

ShellRoot {
	id: root

	LazyLoader {
		id: underlayLoader
		Underlay {}
		loading: true
		onLoadingChanged: barLoader.loading = true
	}
	LazyLoader {
		id: barLoader
		Bar {}
		loading: false
		onLoadingChanged: {
			pmenuLoader.loading = true
		}
	}
	LazyLoader {
		id: pmenuLoader
		Powermenu {}
		loading: false
		onLoadingChanged: {
			launcherLoader.loading = true
		}
	}
	LazyLoader {
		id: launcherLoader
		AppLauncher {}
		loading: false
		onLoadingChanged: { }
	}
}
