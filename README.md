# 26 Homestead fixes, ready to open as pull requests

Prepared December 26, 2026. This branch holds only the PR texts and a script. It is not part of the mod and never gets merged.

- **From:** `devinhorowitz/Homestead`, one branch and one commit per fix, listed below, worst bug first.
- **To:** `main` of `DamageZedd/Homestead-Stalker-Settlement-Builder`. The branches start from v1.4.8 (`4075134`).
- **Checked:** 25 have a script that runs the mod's own code, shows the bug on v1.4.8 and passes with the fix. `survivor-cap-text` changes text only, and the suit half of `armory-one-settler-per-item` has no test. The repo's own tests pass on every branch, and with all 26 merged together, which gave no conflicts.
- **Not checked:** nothing has been tried in the game, and each PR says so. If one is tried first, change its last line in `prs/<branch>.md`.

## Steps

The PRs are public and go out under Devin's name, so open them only when Devin asks for it in that session.

1. Fetch DamageZedd's `main`. If it has moved past `4075134`, check that each branch still merges and that its bug is still there. Leave out any that was fixed meanwhile.
2. Run `bash open-prs.sh` to see what would be opened. It changes nothing.
3. Run `bash open-prs.sh --go` to open them, or `bash open-prs.sh --go <branch> ...` for some of them. It needs `gh` signed in as `devinhorowitz`, and it skips a branch that already has a PR.

`tools/tests/test_raiders.lua` needs Lua 5.1. Under LuaJIT it fails on `main` too.

## The fixes

1. `stock-caps-count-items`: Medic and Chemist: count the stock caps in items again, not uses
2. `armory-one-settler-per-item`: Armory: give a gun or suit to one settler, not to everyone who wants it that moment
3. `hired-strike-team`: Raids: don't release a strike team the player has hired
4. `overhaul-gamma-condition`: Technician overhaul: don't charge for the condition G.A.M.M.A. pins at 0.83
5. `retaliation-one-at-a-time`: Retaliation: a second faction's strike waits for the first instead of replacing it
6. `garrison-second-squad`: Outposts: count the second squad in the garrison, Recon Intel and the raid odds
7. `radio-job-reports`: Radio feed: file the jobs' reports under their settlement's channel
8. `bodyguard-wait-order`: A bodyguard told to wait keeps waiting after a hit
9. `boundary-rescan-forced`: Boundary slider: really rescan when there is one settlement on the level
10. `snap-second-squad`: Outposts: move a stronghold's second squad with its camp
11. `desertion-cooldown`: Morale: keep the two-hour pause between desertions through a save
12. `respawned-bodyguard`: Invincible Settlers: a settler who died comes back to their job, in their own faction
13. `trader-every-stall`: Trader: sell from every Market Stall, not only the first one found
14. `offline-item-weight`: Storage away from the player: weigh part-used items as part-used in the pause check
15. `list-shows-raid`: PDA: a settlement under attack is red in the settlement list
16. `unnamed-settlement-alerts`: Alerts: say which settlement, also when it has no name
17. `radio-clear-channel`: Radio feed: Clear Log clears the channel that is open
18. `radio-repeated-reports`: Radio feed: log a report again when it happens again later
19. `raider-ready`: PDA: a raider at home reads Ready, not 0%
20. `recruit-back-wounds`: Recruiting a settler back keeps their wound, rest and hunger
21. `recreated-settler-ids`: A re-created settler keeps their expedition in the PDA and their place in a raid
22. `rtz-new-outpost`: Real Time Zones: don't shorten a new outpost's first stay twice
23. `rtz-day-windows`: Real Time Zones: scale the retaliation's one-day windows
24. `rtz-raider-wound-clock`: Real Time Zones: judge a raider's wound by the raid clock everywhere
25. `survivor-cap-text`: Survivor cap message: point to the MCM option, not to beds
26. `faction-names`: Messages: show faction names instead of their ids
