---
description: Open the Twende racing game in the browser, and work on a task meanwhile
argument-hint: "[what Claude should work on]"
disable-model-invocation: true
allowed-tools: Bash(sh *open-game.sh*)
---

!`sh "${CLAUDE_PLUGIN_ROOT}/scripts/open-game.sh" "${CLAUDE_PLUGIN_DATA}" "${CLAUDE_SESSION_ID}"`

If the line above gives a link to open by hand, show the player that link first.

The player is racing while you work on this task:

<task>
$ARGUMENTS
</task>

If the task is empty, reply only with: "Twende is open. Give me something to do and I'll tell you when it's done." Otherwise do the task as you would without the game, and do not mention the game again.
