`get_camp_label` names a settlement the player hasn't renamed by its level ("Cordon Settlement", with a number when there are two), but the reports still fall back to "Camp" or "Settlement". With two unnamed settlements a raid, a shortage or the low-morale warning doesn't say where it is, and a Russian game shows the English word.

The raid, retaliation, needs, hunger, morale, desertion, harvester and fast travel messages, and the Hunter's and Scavenger's radio entries, now use `get_camp_label`. A named settlement reads as before.

The test runs the real `resolve_offline_retaliation` with an unnamed settlement: "Garbage Settlement was breached..." (main: "Settlement was breached..."). The other places are the same replacement. `test_needs.lua` and `test_retaliation.lua` get a stub for the function.

Not tried in the game.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
