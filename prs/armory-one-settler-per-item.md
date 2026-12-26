`process_settler_equipment` runs for every settler in one job tick, and after a sleep they are all due at once. A transfer reaches the box on a later frame, so the box still lists a gun that was just given away. Every settler with a worse gun picks the same one: the first gets it, and each of the others hands in their own gun and receives nothing. They stand unarmed, with an "equipped" tip each, until a later check gives one of them a gun back. A gun they handed in below 45% condition is never picked up again.

In the engine, `transfer_item` sends GE_TRADE_SELL and GE_TRADE_BUY. The server refuses the second sell ("can't find child") and the second buy (the item already has a parent).

The items promised in the current frame are now remembered and skipped by the next settler, for guns, their ammo and suits.

The test runs the real `update_camp_jobs` with three settlers holding pistols and one rifle in the Armory Crate, and transfers that follow the engine's rules:
1. one settler gets the rifle, the other two keep their pistols (main: both unarmed);
2. one "equipped" tip (main: three);
3. with the pistols at 40%, the two are still armed at the end (main: unarmed for good).

The suit half (Dynamic NPC Armor Visuals) has the same change but no test.

Not tried in the game.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
