extends SceneTree
## The export plugin's pure decisions: the AAR for the build type and the Play review library.
const Export = preload("res://addons/syntaxcircus_store_review/export_plugin.gd")

var failures: Array[String] = []
var checks := 0

func check(condition: bool, message: String) -> void:
	checks += 1
	if not condition:
		failures.append(message)
		print("FAIL: ", message)

func _initialize() -> void:
	check(Export.libraries_for(true) == PackedStringArray(["syntaxcircus_store_review/bin/debug/SyntaxCircusStoreReview-debug.aar"]), "debug AAR")
	check(Export.libraries_for(false) == PackedStringArray(["syntaxcircus_store_review/bin/release/SyntaxCircusStoreReview-release.aar"]), "release AAR")
	check(Export.dependencies() == PackedStringArray(["com.google.android.play:review:2.0.2"]), "Play review dependency")
	print("EXPORT PLUGIN TESTS: %d checks, %d failures" % [checks, failures.size()])
	quit(0 if failures.is_empty() else 1)
