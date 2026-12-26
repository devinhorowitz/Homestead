When a retaliation timer runs out, `update_rival_camps` writes `pending_retaliation` on the target settlement without looking whether one is there already. Hit two factions while away from home and both hit squads are announced, but only the last one comes. Each replacement also restarts the 24 hours after which an ignored strike is settled offline, so regular strikes can put it off for ever.

A timer now stays where it is while its target settlement has a strike pending, and fires on a later tick.

The test runs the real `queue_faction_retaliation`, `update_rival_camps` and `process_camp_raids` with the player away:
1. two factions: two warnings and two strikes, at 26 and 50 hours (main: two warnings, one strike);
2. five strikes, one every 20 hours, over 100 hours: four settled and the fifth pending (main: none).

Not tried in the game.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
