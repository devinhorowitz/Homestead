An outpost founded on another level gets its spot checked on the first visit. When it has to move to flat ground, `snap_rival_camps_to_ground` moves the chest, the furniture and the first squad, but not the squads in `extra_squad_ids`. A stronghold's second squad stays on the rejected spot, which can be a wall or a roof.

The second squad now gets positions around the chest too.

The test runs the real `snap_rival_camps_to_ground` on a stronghold 30 m from its smart terrain, where only the first 15 m are walkable: both squads end up 3.6 m from the moved chest (main: the second is 19.8 m away).

Not tried in the game.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
