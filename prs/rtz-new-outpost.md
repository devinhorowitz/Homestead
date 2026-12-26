With Real Time Zones locked at factor 1, Homestead's timers run at 1/6. A new outpost rolls its stay and its skirmish pause on that scale, but its record has no `timer_scale`. The first `sync_timer_scale` takes it for a record from an unscaled save and scales both again. The first stay lasts 15 to 25 real minutes instead of 1.5 to 2.5 hours, so new outposts leave or upgrade far too early.

The new record now carries the scale it was made with.

The test runs the real `spawn_single_rival_camp` and `sync_timer_scale`:
1. with Real Time Zones, a stay of 89 real minutes and a pause of 60 stay so after the first tick (main: 15 and 10);
2. control: without it nothing changes, on both trees.

Not tried in the game.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
