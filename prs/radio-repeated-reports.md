`add_camp_radio_log` drops a report whose text is among the 5 newest entries, whatever their time. In a quiet settlement "Vasya harvested 5 wood" at 10:00 and again at 19:00 stays one line, stamped 10:00. The check also returns before the settlement's own log, so when two settlements send the same words, the second one's channel never gets them.

A report now counts as a repeat only when the time matches too, and the settlement's log is checked on its own. The clean-up in `load_state` uses the same rule. A report sent twice at once is still one line.

The test runs the real radio module and `camp_send_tip`:
1. the same report 9 hours later is a new line with its own time (main: dropped);
2. the same words from two settlements reach both channels (main: only the first).

Not tried in the game.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
