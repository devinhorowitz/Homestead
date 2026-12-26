#228 passes the raid to the settlement list, but `SettlementListItem` doesn't draw it: the card has room for the picture and the name only. With two settlements, a raid on the one that isn't selected doesn't show.

The name of a settlement under attack is now in the danger color, and the list is checked again with the status bar's 5-second tick, so a raid that starts or ends with the page open shows too. No layout file changes.

The test runs the real list item and the new tick:
1. a settlement under attack when the list is built is "danger", the selected calm one "heading" (main: "body" and "heading");
2. when the raid moves to the other settlement, and when it ends, the colors follow on the next tick.

Not tried in the game.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
