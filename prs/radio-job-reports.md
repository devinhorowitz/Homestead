The Radio page has a channel per settlement, but `add_camp_radio_log` files a report there only when it gets a hub id, and most job reports pass none: the Crafter, Technician, Medic, Electrician, Woodcutter, Brewer, Farmer, Trader, Scrapper and Chemist, and the Hunter's and Scavenger's hauls. A busy settlement's channel says there is no activity, or shows only raids and shortages.

`update_camp_jobs` now notes the settlement it is working on, and a report without a hub id sent in that moment is filed under it. The All channel is unchanged.

The test runs the real `update_camp_jobs` and radio module:
1. an hour of a Medic's work: the settlement's channel has the report (main: empty);
2. control: a report without a hub id from outside the job loop goes to All only, on both trees.

Not tried in the game.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
