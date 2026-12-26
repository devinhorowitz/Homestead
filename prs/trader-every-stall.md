`process_trader_job` takes the first Market Stall in `camp.structures` and stops looking. With two stalls, the goods in the other one are never sold: the Trader reads "Nothing to Sell" when the first is empty or was never opened, while Homestead's own surplus code fills both.

The Trader now gathers the goods of all the settlement's stalls and sells the dearest 12, as before.

The test runs the real `process_trader_job` with two stalls and 20 loaves in the second:
1. first stall never opened: 12 loaves sold (main: nothing);
2. first stall opened and empty: 12 sold (main: nothing).

Not tried in the game.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
