extends "res://addons/syntaxcircus_store_review/store_review_service.gd"
## For a game's own tests: records requests and answers as told.

var is_available := true
var result := true
var requests := 0

func available() -> bool:
	return is_available

func request_review() -> bool:
	requests += 1
	return is_available and result
