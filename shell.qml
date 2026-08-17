import Quickshell
import "./modules/Bar"
import "./modules/AppLauncher"
import "./modules/Powermenu"

ShellRoot {
	id: root


	LazyLoader {
		id: pmenuLoader
		Powermenu {}
		loading: false
	}
	LazyLoader {
		id: topBezelLoader
		TopBezel {}
		loading: false
		onLoadingChanged: {}
	}
	LazyLoader {
		id: bottomBezelLoader
		BottomBezel {}
		loading: false
		onLoadingChanged: {}
	}
	LazyLoader {
		id: rightBezelLoader
		RightBezel {}
		loading: true
		onLoadingChanged: {
			pmenuLoader.loading = true
			topBezelLoader.loading = true
			bottomBezelLoader.loading = true
		}
	}
	LazyLoader {
		id: barLoader
		Bar {}
		loading: true
	}
	AppLauncher {}
}
