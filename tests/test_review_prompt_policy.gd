extends SceneTree
## The pure timing rules: enough different days, one retry after a long wait, never more than the maximum, and no on odd input.
const Policy = preload("res://addons/syntaxcircus_store_review/review_prompt_policy.gd")
const DAY := 86400
const START := 1_800_000_000

var failures: Array[String] = []
var checks := 0

func check(condition: bool, message: String) -> void:
	checks += 1
	if not condition:
		failures.append(message)
		print("FAIL: ", message)

func _initialize() -> void:
	var state := {}
	check(not Policy.is_due(state, START), "a fresh install is not due")
	state = Policy.record_day(state, START)
	state = Policy.record_day(state, START + 60)
	check(state.day_count == 1, "two entries on one day count once")
	check(not Policy.is_due(state, START + 60), "one day is not enough")
	state = Policy.record_day(state, START + DAY)
	check(state.day_count == 2 and Policy.is_due(state, START + DAY), "due on the second day")
	check(not Policy.is_due(state, START - DAY), "a clock moved backwards never asks")
	check(Policy.record_day(state, START - DAY).day_count == 2, "a clock moved backwards adds no day")
	check(Policy.is_due(state, START + DAY, {"min_days": 2}) and not Policy.is_due(state, START + DAY, {"min_days": 3}), "settings override the defaults")

	var asked := Policy.mark_asked(state, START + DAY)
	check(asked.ask_count == 1 and asked.asked_at == START + DAY, "an ask is recorded")
	check(state.get("ask_count", 0) == 0, "the input state is not changed")
	check(not Policy.is_due(asked, START + DAY), "not due again at once")
	check(not Policy.is_due(asked, START + DAY + 90 * DAY - 1), "not due a second short of the wait")
	check(Policy.is_due(asked, START + DAY + 90 * DAY), "one retry after 90 days")
	var twice := Policy.mark_asked(asked, START + 100 * DAY)
	check(not Policy.is_due(twice, START + 1000 * DAY), "never a third time")

	var from_json: Dictionary = JSON.parse_string(JSON.stringify(state))
	check(Policy.is_due(from_json, START + DAY), "numbers read back from JSON still work")
	check(not Policy.is_due({"day_count": "lots"}, START), "junk is not due")
	check(Policy.record_day({"day_count": [1]}, START).day_count == 1, "junk is replaced when a day is recorded")

	print("POLICY TESTS: %d checks, %d failures" % [checks, failures.size()])
	quit(0 if failures.is_empty() else 1)
