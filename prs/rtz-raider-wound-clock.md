A raider's `wounded_until` is on the raiders' own clock (`raiders_now`), which cancels the jumps Real Time Zones makes in the game clock. Living Needs compares it with `game_sec`. After such a jump a freshly wounded raider reads "Fed" in the roster and gets no Medical Care while the Job column counts the wound down, or stays "Wounded" and uses up medicine after recovering.

Living Needs now reads that timer on the raid clock. The settlers' own `wounded_until` stays on the game clock.

The test runs the real raiders and needs scripts through a 9-hour jump: a fresh wound reads "wounded" in both (main: "fed" in Needs). Without Real Time Zones the two clocks are the same.

Not tried in the game.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
