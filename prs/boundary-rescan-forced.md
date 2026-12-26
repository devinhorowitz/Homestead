Changing the settlement radius in the MCM says "all settlement structures have been rescanned". With one settlement on the level it calls `scan_camp_structures` without `force`, which returns the list cached for up to 10 minutes. Beds and boxes that the new radius takes in are not counted until then, and ones it leaves out still are. With two or more settlements the cache isn't used and it works.

Both calls now pass `force`.

The test runs the real `process_boundary_rescan` and scan module with a bed at 40 m and one at 60 m: raising the slider from 50 to 80 counts both at once (main: one, and still one 5 minutes later).

Not tried in the game.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
