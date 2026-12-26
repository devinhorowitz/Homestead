`npc_on_hit_callback` clears `npcx_beh_wait` on any settler hit by a stalker or a mutant, so that a settler holding a post reacts. On a settler loaned as a bodyguard that info portion is the player's own "wait here" order (`beh_companion.ltx`: `{+npcx_beh_wait} beh_wait, beh_move`). One hit, the player's stray shot included, and they walk back to the player.

A companion's order is now left alone. The Invincible Settlers heal below it still runs for them.

The test runs the real `npc_on_hit_callback`: a bodyguard on wait still has the order after a hit (main: cleared).

Not tried in the game.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
