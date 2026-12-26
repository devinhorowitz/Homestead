With Invincible Settlers on, a settler who dies is re-created at the settlement from their record. Two parts of the record come out wrong:

- one killed as the player's bodyguard comes back marked as a companion, though the new NPC follows nobody. They stand at the hub without a job and the PDA shows [COMPANION] until the next load;
- the new NPC gets the settlement's most common faction instead of their own, so a Duty settler among Loners comes back a Loner.

The settler now goes back to the job that was paused for the loan, with its progress, and keeps their own faction, as `restore_missing_settler` already does. The settlement's faction is used only when the record has none.

The test runs the real `npc_on_death_callback` and `respawn_settler` on a Duty cook killed as a bodyguard in a mostly Loner settlement: the new record is a cook, no companion, and Duty (main: companion, Loner).

Not tried in the game.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
