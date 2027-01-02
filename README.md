# Synthesis Homebrew tap

Versioned installation commands for Synthesis, Synthesis Story Review, Synthesis Console and Ownwords.
Each formula downloads an exact GitHub release archive and checks its SHA-256.
Installation does not enroll a workspace, enable agent hooks or start services.
Run the installed command's explicit setup operation to choose adoption settings.

The installation guide and component comparison are at https://synthesiswork.org/download/.
Synthesis works in Claude Code, Codex, Muse, DeepSeek Harness, OpenCode and Google Antigravity.
Updates use normal Homebrew operations and are never forced by these packages.

Synthesis Story Review began as SlopCheck. Run `brew install synthesisengineering/tap/synthesis-story-review` to install it and `synthesis-story-review --list-models` to check the command. Homebrew maps the original `slopcheck` formula to the new name. [Open the editor](https://storyreview.synthesiswork.org/).
