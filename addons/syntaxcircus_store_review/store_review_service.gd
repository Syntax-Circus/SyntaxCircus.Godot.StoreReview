extends RefCounted
## Store review contract, and the do-nothing service for desktop and tests that need "not available".
## A request only means the OS was asked. Neither store says whether it showed anything or what the player did.

func available() -> bool:
	return false

## True when the request was handed to the OS. Never throws.
func request_review() -> bool:
	return false
