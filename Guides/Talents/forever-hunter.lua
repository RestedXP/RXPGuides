local _, addon = ...

if addon.player.class ~= "HUNTER" or addon.game ~= "FOREVER" then return end

addon.talents.RegisterGuide([[
#name Beast Mastery 10-60
#minLevel 10
#maxLevel 60
#order 1

level -- Deadly Aspects (Rank 1)
    .talent 1,1,2,1

level -- Deadly Aspects (Rank 2)
    .talent 1,1,2,2

level -- Deadly Aspects (Rank 3)
    .talent 1,1,2,3

level -- Deadly Aspects (Rank 4)
    .talent 1,1,2,4

level -- Deadly Aspects (Rank 5)
    .talent 1,1,2,5

level -- Focused Fire (Rank 1)
    .talent 1,2,1,1

level -- Focused Fire (Rank 2)
    .talent 1,2,1,2

level -- Endurance Training (Rank 1)
    .talent 1,1,3,1

level -- Improved Revive Pet (Rank 1)
    .talent 1,2,3,1

level -- Improved Revive Pet (Rank 2)
    .talent 1,2,3,2

level -- Bestial Swiftness (Rank 1)
    .talent 1,3,2,1

level -- Pathfinding (Rank 1)
    .talent 1,3,1,1

level -- Pathfinding (Rank 2)
    .talent 1,3,1,2

level -- Unleashed Fury (Rank 1)
    .talent 1,3,3,1

level -- Unleashed Fury (Rank 2)
    .talent 1,3,3,2

level -- Summon Hawk (Rank 1)
    .talent 1,4,4,1

level -- Unleashed Fury (Rank 3)
    .talent 1,3,3,3

level -- Unleashed Fury (Rank 4)
    .talent 1,3,3,4

level -- Unleashed Fury (Rank 5)
    .talent 1,3,3,5

level -- Ferocity (Rank 1)
    .talent 1,4,3,1

level -- Intimidation (Rank 1)
    .talent 1,5,2,1

level -- Bestial Discipline (Rank 1)
    .talent 1,5,4,1

level -- Bestial Discipline (Rank 2)
    .talent 1,5,4,2

level -- Ferocity (Rank 2)
    .talent 1,4,3,2

level -- Ferocity (Rank 3)
    .talent 1,4,3,3

level -- Ferocity (Rank 4)
    .talent 1,4,3,4

level -- Ferocity (Rank 5)
    .talent 1,4,3,5

level -- Frenzy (Rank 1)
    .talent 1,6,3,1

level -- Frenzy (Rank 2)
    .talent 1,6,3,2

level -- Frenzy (Rank 3)
    .talent 1,6,3,3

level -- Bestial Wrath (Rank 1)
    .talent 1,7,2,1

level -- Frenzy (Rank 4)
    .talent 1,6,3,4

level -- Frenzy (Rank 5)
    .talent 1,6,3,5

level -- Lethal Attacks (Rank 1)
    .talent 2,1,3,1

level -- Lethal Attacks (Rank 2)
    .talent 2,1,3,2

level -- Lethal Attacks (Rank 3)
    .talent 2,1,3,3

level -- Lethal Attacks (Rank 4)
    .talent 2,1,3,4

level -- Lethal Attacks (Rank 5)
    .talent 2,1,3,5

level -- Improved Stings (Rank 1)
    .talent 2,2,1,1

level -- Improved Stings (Rank 2)
    .talent 2,2,1,2

level -- Improved Stings (Rank 3)
    .talent 2,2,1,3

level -- Careful Aim (Rank 1)
    .talent 2,2,3,1

level -- Careful Aim (Rank 2)
    .talent 2,2,3,2

level -- Rapid Killing (Rank 1)
    .talent 2,3,1,1

level -- Rapid Killing (Rank 2)
    .talent 2,3,1,2

level -- Careful Aim (Rank 3)
    .talent 2,2,3,3

level -- Careful Aim (Rank 4)
    .talent 2,2,3,4

level -- Careful Aim (Rank 5)
    .talent 2,2,3,5

level -- Trueshot Aura (Rank 1)
    .talent 2,4,2,1

level -- Mortal Shots (Rank 1)
    .talent 2,4,3,1

level -- Mortal Shots (Rank 2)
    .talent 2,4,3,2
]])
