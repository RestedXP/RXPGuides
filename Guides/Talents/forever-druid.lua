local _, addon = ...

if addon.player.class ~= "DRUID" or addon.game ~= "FOREVER" then return end

addon.talents.RegisterGuide([[
#name Feral 10-60
#minLevel 10
#maxLevel 60
#order 1

level -- Ferocity (Rank 1)
    .talent 2,1,2,1

level -- Ferocity (Rank 2)
    .talent 2,1,2,2

level -- Ferocity (Rank 3)
    .talent 2,1,2,3

level -- Ferocity (Rank 4)
    .talent 2,1,2,4

level -- Ferocity (Rank 5)
    .talent 2,1,2,5

level -- Feral Swiftness (Rank 1)
    .talent 2,2,1,1

level -- Feral Swiftness (Rank 2)
    .talent 2,2,1,2

level -- Furor (Rank 1)
    .talent 2,1,3,1

level -- Furor (Rank 2)
    .talent 2,1,3,2

level -- Furor (Rank 3)
    .talent 2,1,3,3

level -- Feral Charge (Rank 1)
    .talent 2,3,3,1

level -- Savage Fury (Rank 1)
    .talent 2,3,2,1

level -- Savage Fury (Rank 2)
    .talent 2,3,2,2

level -- Sharpened Claws (Rank 1)
    .talent 2,3,4,1

level -- Sharpened Claws (Rank 2)
    .talent 2,3,4,2

level -- Predatory Discipline (Rank 1)
    .talent 2,4,3,1

level -- Lacerate (Rank 1)
    .talent 2,4,2,1

level -- Blood Frenzy (Rank 1)
    .talent 2,4,4,1

level -- Blood Frenzy (Rank 2)
    .talent 2,4,4,2

level -- Predatory Strikes (Rank 1)
    .talent 2,4,1,1

level -- Leader of the Pack (Rank 1)
    .talent 2,5,2,1

level -- Predatory Strikes (Rank 2)
    .talent 2,4,1,2

level -- Predatory Strikes (Rank 3)
    .talent 2,4,1,3

level -- Furor (Rank 4)
    .talent 2,1,3,4

level -- Furor (Rank 5)
    .talent 2,1,3,5

level -- Rend and Tear (Rank 1)
    .talent 2,6,1,1

level -- Rend and Tear (Rank 2)
    .talent 2,6,1,2

level -- Rend and Tear (Rank 3)
    .talent 2,6,1,3

level -- Rend and Tear (Rank 4)
    .talent 2,6,1,4

level -- Rend and Tear (Rank 5)
    .talent 2,6,1,5

level -- Shifting Power (Rank 1)
    .talent 2,7,3,1

level -- Genesis (Rank 1)
    .talent 1,1,3,1

level -- Genesis (Rank 2)
    .talent 1,1,3,2

level -- Genesis (Rank 3)
    .talent 1,1,3,3

level -- Genesis (Rank 4)
    .talent 1,1,3,4

level -- Genesis (Rank 5)
    .talent 1,1,3,5

level -- Nature's Reach (Rank 1)
    .talent 1,2,4,1

level -- Nature's Reach (Rank 2)
    .talent 1,2,4,2

level -- Nature's Majesty (Rank 1)
    .talent 1,2,3,1

level -- Nature's Majesty (Rank 2)
    .talent 1,2,3,2

level -- Heart of the Wild (Rank 1)
    .talent 3,1,3,1

level -- Heart of the Wild (Rank 2)
    .talent 3,1,3,2

level -- Heart of the Wild (Rank 3)
    .talent 3,1,3,3

level -- Heart of the Wild (Rank 4)
    .talent 3,1,3,4

level -- Heart of the Wild (Rank 5)
    .talent 3,1,3,5

level -- Naturalist (Rank 1)
    .talent 3,2,1,1

level -- Naturalist (Rank 2)
    .talent 3,2,1,2

level -- Naturalist (Rank 3)
    .talent 3,2,1,3

level -- Naturalist (Rank 4)
    .talent 3,2,1,4

level -- Naturalist (Rank 5)
    .talent 3,2,1,5
]])
