A quarter of new outposts are strongholds with a second squad, and every tier 3 outpost gets one. The visible assault counts both squads, but the PDA's Garrison line, Recon Intel and the odds of the raid read only `squad_id`. The page shows 3 men where 6 stand, and since a raid out of sight is rolled on those odds, it is far easier than the same raid fought in front of the player.

`garrison_ids` and `garrison_alive` move above `target_info`, and the odds, Recon Intel and the PDA use them.

The test runs the real `raiders_outpost_status`:
1. an outpost with two squads of 3: Recon Intel says 6 and the odds are 47% (main: 3 and 78%);
2. control: one squad of 3 gives 3 and 78%, on both trees.

Raids on two-squad outposts get harder with this, which is what the visible assault already played.

Not tried in the game.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
