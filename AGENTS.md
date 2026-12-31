# Workspace preference

Use feature branches in the existing checkout. Do not create Git worktrees; the repository owner explicitly dislikes them.

# Notes for agents

- The addon in `addons/syntaxcircus_store_review/` is consumed by copying (vendoring) into game repos with a hash
  manifest. Keep it free of any game-specific path, copy, UI or persistence.
- Never add a pre-prompt or an opinion question in front of the store dialog: both stores forbid it.
- Nothing native runs at plugin load. A request happens only when the game calls `request_review()`.
- Tests: `godot --headless --path . --script res://tests/<name>.gd`.
