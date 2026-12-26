`clear_camp_radio_logs` can clear one settlement's log, but the Clear Log button calls it without the channel. With one settlement's channel open, it wipes All and every other settlement's log too.

The button now passes the open channel. On All it clears everything, as before.

The test runs the real `OnRadioClearClicked` and radio module with reports from two settlements:
1. Clear Log on the first one's channel: its log is empty, the other's and All keep theirs (main: all three empty);
2. control: on All every log is cleared, on both trees.

Not tried in the game.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
