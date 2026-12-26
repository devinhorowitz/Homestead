G.A.M.M.A.'s Guns Have No Condition puts a gun at 0.83 on every shot. #358 taught the Technician's repair job to judge such a gun by its parts, but the "Overhaul equipped weapon" dialog still adds the missing 17% to its price. With all parts at 100, one shot turns "Already 100%" into an offer of 765, 1615, 2975 or 4420 RU by weapon type. The next shot after paying brings the offer back. A real overhaul costs the same amount too much.

The dialog's text and its charge now price a pinned gun (`gun_condition_pinned`) on its parts alone.

The test runs the real dialog functions with the real `grok_gun_condition_fixed.script`, on an AK-74:
1. all parts at 100, one shot fired: "Already 100%" and nothing charged (main: 1615 RU, and again after the next shot);
2. one part at 60: 3800 RU before and after a shot (main: 5415 RU after it);
3. control: without the G.A.M.M.A. script a gun at 0.83 costs 1615 RU, on both trees.

Not tried in the game.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
