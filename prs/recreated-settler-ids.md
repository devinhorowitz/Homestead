#435 gives the expedition the new id of a settler who had to be re-created. Two places still hold the old one:

- `survivor.npc_id`, set when the expedition leaves. The PDA and `get_job_progress` look the expedition up by it, find nothing, and the roster clears `on_expedition`, so the settler can be sent out a second time;
- the `raider_ids` of a raid under way. A raider re-created during it gets no share, rest or wound when it ends, and taking them off the job doesn't cancel it.

Both now follow the new id.

The test runs the real `restore_missing_settler`:
1. the PDA's lookup finds the expedition (main: nothing);
2. a band of 60 and 61, with 60 re-created as 902, is 902 and 61 (main: 60 and 61).

Not tried in the game.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
