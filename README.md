# SyntaxCircus.Godot.StoreReview

The native in-app review dialog for Godot 4 mobile games: Google Play In-App Review on Android and
`SKStoreReviewController` on iOS, plus pure timing rules. No UI, no persistence, no copy.

> **No support guaranteed.** Published as-is and maintained on a best-effort basis. Issues and PRs are welcome, but there's no
> SLA: fork it or vendor what you need if that's not enough.

## Using it in a game

1. Copy `addons/syntaxcircus_store_review/` into your project (or take the release zip and its `manifest.json` and verify
   the hashes), and enable the plugin in Project Settings.
2. Ask from a calm moment, after something went well:

```gdscript
const Native = preload("res://addons/syntaxcircus_store_review/native_store_review_service.gd")
const Policy = preload("res://addons/syntaxcircus_store_review/review_prompt_policy.gd")

var now := int(Time.get_unix_time_from_system())
state = Policy.record_day(state, now)          # once per launch or resume; save it
if Policy.is_due(state, now):
	state = Policy.mark_asked(state, now)       # save BEFORE asking
	Native.new().request_review()
```

Defaults: played on 2 different days, one retry 90 days later, 2 asks ever. Override with the third argument of `is_due`.

## Store rules

Do not ask the player anything before or while the dialog shows ("Enjoying the game?"), and do not call
`request_review()` from a button: the store may show nothing. For a "Rate" button, open the store page instead.
`true` only means the request was made. Neither store reports what happened.

Android shows the dialog only for builds installed from Play (the internal testing track works). iOS shows it in
development builds and never in TestFlight builds.

## iOS

The addon ships source in `ios/`, because a Godot iOS plugin must be compiled against the game's exact engine version.
On a Mac, place `ios/` as a module in a matching Godot source tree, build the `syntaxcircus_store_review_plugin` SCons
target for device and simulator, combine them into `SyntaxCircusStoreReview.xcframework`, and put it with
`SyntaxCircusStoreReview.gdip` under `res://ios/plugins/`. Then enable `plugins/SyntaxCircusStoreReview` in the iOS
export preset.

## Developing

`./publish.ps1 -DryRun` builds the AARs, runs the tests and writes `dist/<version>/` (zip and manifest.json).
Needs JDK 17, the Android SDK (`ANDROID_HOME`) and Godot 4.8 (`GODOT_PATH`). Pushing a `vX.Y.Z` tag publishes a release.

## License

MIT, see [LICENSE](LICENSE).
