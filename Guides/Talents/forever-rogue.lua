local _, addon = ...

if addon.player.class ~= "ROGUE" or addon.game ~= "FOREVER" then return end

addon.talents.RegisterGuide([[
#name Combat 10-60
#minLevel 10
#maxLevel 60
#order 1

level -- Remorseless Attacks (Rank 1)
    .talent 1,1,2,1

level -- Remorseless Attacks (Rank 2)
    .talent 1,1,2,2

level -- Efficient Strikes (Rank 1)
    .talent 2,1,2,1

level -- Efficient Strikes (Rank 2)
    .talent 2,1,2,2

level -- Coup de Grace (Rank 1)
    .talent 2,1,1,1

level -- Coup de Grace (Rank 2)
    .talent 2,1,1,2

level -- Coup de Grace (Rank 3)
    .talent 2,1,1,3

level -- Deflection (Rank 1)
    .talent 2,2,2,1

level -- Deflection (Rank 2)
    .talent 2,2,2,2

level -- Deflection (Rank 3)
    .talent 2,2,2,3

level -- Precision (Rank 1)
    .talent 2,2,3,1

level -- Precision (Rank 2)
    .talent 2,2,3,2

level -- Riposte (Rank 1)
    .talent 2,3,2,1

level -- Precision (Rank 3)
    .talent 2,2,3,3

level -- Composure (Rank 1)
    .talent 2,3,4,1

level -- Composure (Rank 2)
    .talent 2,3,4,2

level -- Endurance (Rank 1)
    .talent 2,3,1,1

level -- Flawless Execution (Rank 1)
    .talent 2,4,2,1

level -- Weapon Expertise (Rank 1)
    .talent 2,4,3,1

level -- Weapon Expertise (Rank 2)
    .talent 2,4,3,2

level -- Endurance (Rank 2)
    .talent 2,3,1,2

level -- Aggression (Rank 1)
    .talent 2,4,4,1

level -- Blade Flurry (Rank 1)
    .talent 2,5,2,1

level -- Dual Wield Specialization (Rank 1)
    .talent 2,5,1,1

level -- Dual Wield Specialization (Rank 2)
    .talent 2,5,1,2

level -- Hack and Slash (Rank 1)
    .talent 2,5,3,1

level -- Hack and Slash (Rank 2)
    .talent 2,5,3,2

level -- Flash of Steel (Rank 1)
    .talent 2,6,3,1

level -- Flash of Steel (Rank 2)
    .talent 2,6,3,2

level -- Flash of Steel (Rank 3)
    .talent 2,6,3,3

level -- Flash of Steel (Rank 4)
    .talent 2,6,3,4

level -- Flash of Steel (Rank 5)
    .talent 2,6,3,5

level -- Adrenaline Rush (Rank 1)
    .talent 2,7,2,1

level -- Aggression (Rank 2)
    .talent 2,4,4,2

level -- Aggression (Rank 3)
    .talent 2,4,4,3

level -- Hack and Slash (Rank 3)
    .talent 2,5,3,3

level -- Hack and Slash (Rank 4)
    .talent 2,5,3,4

level -- Hack and Slash (Rank 5)
    .talent 2,5,3,5

level -- Malice (Rank 1)
    .talent 1,1,3,1

level -- Malice (Rank 2)
    .talent 1,1,3,2

level -- Malice (Rank 3)
    .talent 1,1,3,3

level -- Ruthlessness (Rank 1)
    .talent 1,2,1,1

level -- Ruthlessness (Rank 2)
    .talent 1,2,1,2

level -- Ruthlessness (Rank 3)
    .talent 1,2,1,3

level -- Improved Slice and Dice (Rank 1)
    .talent 1,2,4,1

level -- Improved Slice and Dice (Rank 2)
    .talent 1,2,4,2

level -- Blood Splatter (Rank 1)
    .talent 1,3,2,1

level -- Malice (Rank 4)
    .talent 1,1,3,4

level -- Malice (Rank 5)
    .talent 1,1,3,5

level -- Lethality (Rank 1)
    .talent 1,3,3,1

level -- Lethality (Rank 2)
    .talent 1,3,3,2
]])
