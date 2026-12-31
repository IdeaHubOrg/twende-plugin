#!/bin/sh
# Calls the player back from the game. Silent in sessions where nobody is playing.
# Usage: tell-player.sh <done|question> <data directory>, with the hook's JSON on standard input

session=$(sed -n 's/.*"session_id"[[:space:]]*:[[:space:]]*"\([A-Za-z0-9_-]*\)".*/\1/p' | head -n 1)
player="$2/players/$session" # Holds the second at which the game was opened
[ -n "$session" ] && [ -f "$player" ] || exit 0

case "$1" in
  question) message="Claude has a question for you" ;;
  *)
    # Opening the game without a task ends Claude's turn at once. That is not news.
    [ $(($(date +%s) - $(cat "$player"))) -ge 15 ] || exit 0
    message="Claude is done"
    rm -f "$player"
    ;;
esac

case "$(uname -s)" in
  Darwin) osascript -e "display notification \"$message\" with title \"Twende\" sound name \"Glass\"" ;;
  *) command -v notify-send && notify-send "Twende" "$message" ;;
esac > /dev/null 2>&1

# Rings the terminal's bell, the only signal that works everywhere
printf '{"terminalSequence":"\\u0007"}\n'
