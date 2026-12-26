#197 fixed the weight of part-used items in a box that is offline, and deposits use it (`get_box_current_weight`). Since 3dfa420 the pause check reads the inventory snapshot's box weights instead, and the snapshot gives every offline item its full weight. A settlement on another level with many part-used items can pause its jobs on "Storage Full" with room left, until the player goes back there.

For an offline item the snapshot now uses the weight kept in `stored_items`, when the record is for the same section.

The test runs the real snapshot and `get_job_paused_status` on a 60 kg box with 22 bags of charcoal with one use left each:
1. offline: 24.6 kg, not paused (main: 59.8 kg, "Storage Full");
2. control: online it weighs 24.6 kg and isn't paused, on both trees.

Not tried in the game.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
