@tool
extends EditorExportPlugin
## Adds the Play In-App Review plugin to Android exports. iOS needs nothing here: the game builds ios/ into a .gdip plugin.
## The decisions are static functions so they are unit-tested without an editor.

const PLUGIN_NAME := "SyntaxCircusStoreReview"
const REVIEW_DEPENDENCY := "com.google.android.play:review:2.0.2"

static func libraries_for(debug: bool) -> PackedStringArray:
	var flavor := "debug" if debug else "release"
	return PackedStringArray(["syntaxcircus_store_review/bin/%s/SyntaxCircusStoreReview-%s.aar" % [flavor, flavor]])

static func dependencies() -> PackedStringArray:
	return PackedStringArray([REVIEW_DEPENDENCY])

func _get_name() -> String:
	return PLUGIN_NAME

func _supports_platform(platform: EditorExportPlatform) -> bool:
	return platform is EditorExportPlatformAndroid

func _get_android_libraries(_platform: EditorExportPlatform, debug: bool) -> PackedStringArray:
	return libraries_for(debug)

func _get_android_dependencies(_platform: EditorExportPlatform, _debug: bool) -> PackedStringArray:
	return dependencies()
