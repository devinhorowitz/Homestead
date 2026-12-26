Below 20% morale at most one settler leaves every two game hours. The time of the last one is `camp._last_abandon_time`, and since v1.4.4 `save_state` drops every key that starts with an underscore. After each load or level change the pause is forgotten, and the 3% roll per settler every 10 seconds starts again at once.

The field loses its underscore.

The test runs the real `process_camp_morale` and `save_state` with six settlers at 5% morale and every roll a leave:
1. one leaves, and nobody follows after a save and a load (main: a second one does);
2. control: another leaves two hours later, on both trees.

Not tried in the game.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
