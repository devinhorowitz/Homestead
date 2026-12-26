#431 made the camp recruit dialog keep a loaned settler's toggles. The new record still loses the state they were in: `wounded_until`, the `raider` table (wound, rest, raid count) and the two hunger timers. A wounded raider taken as a bodyguard and recruited back is healthy, rested and fed at once. Return to Settlement keeps the record, so the two ways back disagree.

This copies them with the rest.

The test runs the real `recruit_npc_to_camp`: a wounded, hungry raider is still wounded, not ready for a raid and hungry (main: healthy and ready).

Not tried in the game.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
