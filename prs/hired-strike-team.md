When the player is at the outpost, the raiders' strike team is a real squad, and `enforce_hostility` makes its members friends with the player. That is what the base game's "join me" dialog asks for, so they can be hired. The squad keeps its id, and the raid's cleanup releases it: 10 real minutes after a won fight even beside the player, or on the first tick after a level change. The companions vanish with whatever they were given.

The garrison and courier code already leaves companion squads alone. This does the same for the strike team: `release_proxy` and the cleanup list skip a squad in `axr_companions.companion_squads`, and a load no longer sends a hired squad back to the outpost.

The test runs the real `raiders_process` with the squad in `companion_squads`:
1. 10 minutes after the fight, beside the player: nothing released (main: the squad and its member);
2. after a level change: nothing released (main: both).

`test_raiders.lua` still passes, so a team that wasn't hired is released as before.

Not tried in the game.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
