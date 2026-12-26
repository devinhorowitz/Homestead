v1.4.4 made `camp_count_item` count the uses left on an item (6d75d92). The jobs that take one use at a time need that, but the stock caps read the same function, and the caps, the inventory snapshot and the PDA count items. A medkit has 2 uses, Akvatab and Kalium 3, kerosene 5 and a jerrycan 8, so:

- a Medic on Auto stops with 1 medkit, 1 Akvatab and 1 Kalium stored (the caps are 8 each, 15 in all), and a Chemist on Fuel stops at 3 cans instead of 10;
- the pause check still counts items, so the job never shows as paused. It fails and retries, and the Medic's "medical supplies are fully stocked!" tip comes back about every 40 seconds.

`camp_count_item` gets an `as_items` argument, used by `is_camp_supply_capped`, the Medic's four stock counts and the Chemist's fuel count. Every other caller still counts uses.

The test runs the real `update_camp_jobs` for 12 hours with a Medic, a Chemist on Fuel and plenty of materials:
1. stored: 3 medkits, 4 Akvatab, 3 Kalium, 5 bandages, 10 kerosene (main: 1, 1, 1, 7, 3);
2. "fully stocked" tips: 0 (main: 931);
3. the PDA status reads "Stockpile Full" and "Fuel Full" (main: not paused).

Not tried in the game.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
