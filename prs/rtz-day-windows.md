The day after which an ignored retaliation strike is settled offline, and the day a breach costs morale (#433) and food, are a plain 86400 game seconds. With Real Time Zones locked at factor 1 that is 24 real hours, while a meal round and the other day-long timers take 4.

The three are multiplied by `game_timer_scale()`, which is 1 without Real Time Zones.

The test runs the real `resolve_offline_retaliation` with the scale at 1/6: the breach lasts 4 real hours (main: 24).

Not tried in the game.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
