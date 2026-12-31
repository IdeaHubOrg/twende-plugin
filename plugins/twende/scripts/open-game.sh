#!/bin/sh
# Opens the game, and notes that this session has a player to tell when Claude is done.
# Usage: open-game.sh <data directory> <session id>

game="https://twende.viralpix.app"

open_in_browser() {
  case "$(uname -s)" in
    Darwin) open "$game" ;;
    MINGW* | MSYS* | CYGWIN*) explorer.exe "$game" || true ;; # Reports failure even when it works
    *)
      if command -v wslview; then
        wslview "$game"
      elif [ -n "${DISPLAY:-}${WAYLAND_DISPLAY:-}" ]; then
        xdg-open "$game"
      else
        return 1 # A server, reached over SSH for example
      fi
      ;;
  esac
}

mkdir -p "$1/players" && date +%s > "$1/players/$2"

if open_in_browser > /dev/null 2>&1; then
  echo "The game is open in the browser."
else
  echo "No browser could be opened here. Open it by hand: $game"
fi
