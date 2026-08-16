import Quickshell
import "./modules/Bar"
import "./modules/AppLauncher"
import "./modules/Powermenu"

ShellRoot {
	LazyLoader {
		id: pmenuLoader
		Powermenu {}
		loading: false
	}
	TopBezel {}
	BottomBezel {}
	LazyLoader {
		id: rightBezelLoader
		RightBezel {}
		loading: true
		onLoadingChanged: pmenuLoader.loading = true
	}
	Bar {}
	AppLauncher {}
}
