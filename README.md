# Twende for Claude Code

Race from Cape Town to Cairo while Claude works. [Twende](https://twende.viralpix.app) is a 3D racing game that runs in your browser. A race takes about a minute.

## Install

```
/plugin marketplace add IdeaHubOrg/twende-plugin
/plugin install twende@twende
```

## Play

Give Claude a task and start racing in one go:

```
/twende:play fix the failing tests
```

The game opens in your browser and Claude gets to work. You are called back when Claude is done, or when it needs your permission.

`/twende:play` on its own just opens the game. You are then told when your next task is done.

## How you are called back

| System | Signal |
|--------|--------|
| macOS | A notification with a sound |
| Linux | A notification, if `notify-send` is installed |
| Windows | The terminal's bell. Needs [Git for Windows](https://git-scm.com/downloads/win) |

You only hear from it in sessions where you opened the game, and once each time.

## What it does on your computer

It opens one web page, and keeps the time you opened it in the plugin's own folder. It reads nothing from your project and sends nothing anywhere. The three short files in [`plugins/twende`](plugins/twende) that do this are easy to check: `hooks/hooks.json`, `scripts/open-game.sh` and `scripts/tell-player.sh`.

## Licence

[MIT](LICENSE), for this plugin. The game it opens is a separate project and is not covered.
