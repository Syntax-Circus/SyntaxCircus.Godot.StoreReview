extends SceneTree
## The service contract: unavailable without the native singleton, hands the request over when there is one.
const Base = preload("res://addons/syntaxcircus_store_review/store_review_service.gd")
const Native = preload("res://addons/syntaxcircus_store_review/native_store_review_service.gd")
const Fake = preload("res://addons/syntaxcircus_store_review/fake_store_review_service.gd")

class Plugin extends RefCounted:
	var calls := 0
	var answer := true
	func request_review() -> bool:
		calls += 1
		return answer

var failures: Array[String] = []
var checks := 0

func check(condition: bool, message: String) -> void:
	checks += 1
	if not condition:
		failures.append(message)
		print("FAIL: ", message)

func _initialize() -> void:
	var none := Base.new()
	check(not none.available() and not none.request_review(), "the base service does nothing")
	check(not Native.supported(), "a desktop run has no native plugin")
	var missing := Native.new()
	check(not missing.available() and not missing.request_review(), "no singleton, no request")
	var plugin := Plugin.new()
	var native := Native.new(plugin)
	check(native.available() and native.request_review() and plugin.calls == 1, "the request reaches the plugin once")
	plugin.answer = false
	check(not native.request_review(), "a refused hand-off is reported")
	var fake := Fake.new()
	check(fake.available() and fake.request_review() and fake.requests == 1, "the fake records requests")
	print("SERVICE TESTS: %d checks, %d failures" % [checks, failures.size()])
	quit(0 if failures.is_empty() else 1)
