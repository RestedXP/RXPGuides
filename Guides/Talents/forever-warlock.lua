local _, addon = ...

if addon.player.class ~= "WARLOCK" or addon.game ~= "FOREVER" then return end

addon.talents.RegisterGuide([[
#name Affliction 10-60
#minLevel 10
#maxLevel 60
#order 1

level -- Improved Corruption (Rank 1)
    .talent 1,1,3,1

level -- Improved Corruption (Rank 2)
    .talent 1,1,3,2

level -- Improved Corruption (Rank 3)
    .talent 1,1,3,3

level -- Improved Corruption (Rank 4)
    .talent 1,1,3,4

level -- Improved Corruption (Rank 5)
    .talent 1,1,3,5

level -- Soul Harvest (Rank 1)
    .talent 1,2,2,1

level -- Soul Harvest (Rank 2)
    .talent 1,2,2,2

level -- Suppression (Rank 1)
    .talent 1,1,2,1

level -- Suppression (Rank 2)
    .talent 1,1,2,2

level -- Improved Drains (Rank 1)
    .talent 1,2,3,1

level -- Amplify Curse (Rank 1)
    .talent 1,3,3,1

level -- Fel Concentration (Rank 1)
    .talent 1,3,2,1

level -- Fel Concentration (Rank 2)
    .talent 1,3,2,2

level -- Fel Concentration (Rank 3)
    .talent 1,3,2,3

level -- Improved Bane of Agony (Rank 1)
    .talent 1,3,1,1

level -- Curse of Exhaustion (Rank 1)
    .talent 1,4,3,1

level -- Nightfall (Rank 1)
    .talent 1,4,2,1

level -- Nightfall (Rank 2)
    .talent 1,4,2,2

level -- Improved Bane of Agony (Rank 2)
    .talent 1,3,1,2

level -- Improved Drains (Rank 2)
    .talent 1,2,3,2

level -- Siphon Life (Rank 1)
    .talent 1,5,2,1

level -- Soul Siphon (Rank 1)
    .talent 1,5,3,1

level -- Soul Siphon (Rank 2)
    .talent 1,5,3,2

level -- Soul Siphon (Rank 3)
    .talent 1,5,3,3

level -- Improved Drains (Rank 3)
    .talent 1,2,3,3

level -- Shadow Mastery (Rank 1)
    .talent 1,6,3,1

level -- Shadow Mastery (Rank 2)
    .talent 1,6,3,2

level -- Shadow Mastery (Rank 3)
    .talent 1,6,3,3

level -- Shadow Mastery (Rank 4)
    .talent 1,6,3,4

level -- Shadow Mastery (Rank 5)
    .talent 1,6,3,5

level -- Wrack (Rank 1)
    .talent 1,7,2,1

level -- Improved Life Tap (Rank 1)
    .talent 1,1,1,1

level -- Improved Life Tap (Rank 2)
    .talent 1,1,1,2

level -- Malevolence (Rank 1)
    .talent 1,4,1,1

level -- Malevolence (Rank 2)
    .talent 1,4,1,2

level -- Malevolence (Rank 3)
    .talent 1,4,1,3

level -- Malevolence (Rank 4)
    .talent 1,4,1,4

level -- Malevolence (Rank 5)
    .talent 1,4,1,5

level -- Grim Reach (Rank 1)
    .talent 1,2,1,1

level -- Grim Reach (Rank 2)
    .talent 1,2,1,2

level -- Bane (Rank 1)
    .talent 3,1,3,1

level -- Bane (Rank 2)
    .talent 3,1,3,2

level -- Bane (Rank 3)
    .talent 3,1,3,3

level -- Bane (Rank 4)
    .talent 3,1,3,4

level -- Bane (Rank 5)
    .talent 3,1,3,5

level -- Molten Skin (Rank 1)
    .talent 3,2,1,1

level -- Molten Skin (Rank 2)
    .talent 3,2,1,2

level -- Molten Skin (Rank 3)
    .talent 3,2,1,3

level -- Molten Skin (Rank 4)
    .talent 3,2,1,4

level -- Molten Skin (Rank 5)
    .talent 3,2,1,5

level -- Shadowburn (Rank 1)
    .talent 3,3,3,1
]])
