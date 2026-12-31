extends "res://addons/syntaxcircus_store_review/store_review_service.gd"
## Drives the SyntaxCircusStoreReview engine singleton: the Kotlin plugin on Android, the native plugin on iOS.
## Nothing native happens until request_review().

const SINGLETON := "SyntaxCircusStoreReview"

var _plugin: Object

static func supported() -> bool:
	return Engine.has_singleton(SINGLETON)

## `plugin` is only passed by tests; in a game call `.new()`.
func _init(plugin: Object = null) -> void:
	_plugin = plugin if plugin != null else (Engine.get_singleton(SINGLETON) if supported() else null)

func available() -> bool:
	return _plugin != null

func request_review() -> bool:
	if _plugin == null:
		return false
	return bool(_plugin.call("request_review"))
