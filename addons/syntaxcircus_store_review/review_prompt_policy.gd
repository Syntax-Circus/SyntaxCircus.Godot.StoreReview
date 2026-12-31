extends RefCounted
## Pure rules for when asking for a review is appropriate. The game persists the state Dictionary; nothing here reads a clock or
## a file. Times are unix seconds. Odd input never raises, it only means "not due".
##
## State keys: day_count, last_day (UTC day number), asked_at, ask_count.

const DAY_SECONDS := 86400
const DEFAULTS := {"min_days": 2, "max_asks": 2, "retry_after_days": 90}

## Returns the state with today counted, at most once per UTC day. A clock moved backwards adds nothing.
static func record_day(state: Dictionary, now: int) -> Dictionary:
	var next := state.duplicate()
	var day: int = now / DAY_SECONDS
	if _int(state, "day_count") <= 0 or day > _int(state, "last_day"):
		next["day_count"] = maxi(_int(state, "day_count"), 0) + 1
		next["last_day"] = day
	return next

static func is_due(state: Dictionary, now: int, settings: Dictionary = {}) -> bool:
	var rules := DEFAULTS.merged(settings, true)
	if _int(state, "day_count") < int(rules.min_days) or now / DAY_SECONDS < _int(state, "last_day"):
		return false
	var asks := _int(state, "ask_count")
	if asks <= 0:
		return true
	var asked := _int(state, "asked_at")
	if asks >= int(rules.max_asks) or asked <= 0:
		return false
	return now - asked >= int(rules.retry_after_days) * DAY_SECONDS

## Returns the state with an ask recorded. Save it BEFORE requesting the review, so a hidden dialog can never loop.
static func mark_asked(state: Dictionary, now: int) -> Dictionary:
	var next := state.duplicate()
	next["ask_count"] = maxi(_int(state, "ask_count"), 0) + 1
	next["asked_at"] = now
	return next

static func _int(state: Dictionary, key: String) -> int:
	var value: Variant = state.get(key, 0)
	return int(value) if value is int or value is float else 0
