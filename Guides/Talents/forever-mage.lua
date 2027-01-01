local _, addon = ...

if addon.player.class ~= "MAGE" or addon.game ~= "FOREVER" then return end

addon.talents.RegisterGuide([[
#name Arcane 10-60
#minLevel 10
#maxLevel 60
#order 1

level -- Improved Channeling (Rank 1)
    .talent 1,1,2,1

level -- Improved Channeling (Rank 2)
    .talent 1,1,2,2

level -- Improved Channeling (Rank 3)
    .talent 1,1,2,3

level -- Improved Channeling (Rank 4)
    .talent 1,1,2,4

level -- Improved Channeling (Rank 5)
    .talent 1,1,2,5

level -- Missile Barrage (Rank 1)
    .talent 1,2,4,1

level -- Missile Barrage (Rank 2)
    .talent 1,2,4,2

level -- Arcane Subtlety (Rank 1)
    .talent 1,2,1,1

level -- Arcane Subtlety (Rank 2)
    .talent 1,2,1,2

level -- Arcane Concentration (Rank 1)
    .talent 1,2,3,1

level -- Arcane Blast (Rank 1)
    .talent 1,3,4,1

level -- Arcane Concentration (Rank 2)
    .talent 1,2,3,2

level -- Arcane Concentration (Rank 3)
    .talent 1,2,3,3

level -- Arcane Concentration (Rank 4)
    .talent 1,2,3,4

level -- Arcane Concentration (Rank 5)
    .talent 1,2,3,5

level -- Arcane Meditation (Rank 1)
    .talent 1,4,3,1

level -- Arcane Wrath (Rank 1)
    .talent 1,4,4,1

level -- Arcane Meditation (Rank 2)
    .talent 1,4,3,2

level -- Arcane Meditation (Rank 3)
    .talent 1,4,3,3

level -- Arcane Impact (Rank 1)
    .talent 1,3,2,1

level -- Presence of Mind (Rank 1)
    .talent 1,5,2,1

level -- Arcane Mind (Rank 1)
    .talent 1,5,3,1

level -- Arcane Mind (Rank 2)
    .talent 1,5,3,2

level -- Arcane Mind (Rank 3)
    .talent 1,5,3,3

level -- Arcane Mind (Rank 4)
    .talent 1,5,3,4

level -- Arcane Mind (Rank 5)
    .talent 1,5,3,5

level -- Arcane Instability (Rank 1)
    .talent 1,6,3,1

level -- Arcane Instability (Rank 2)
    .talent 1,6,3,2

level -- Arcane Instability (Rank 3)
    .talent 1,6,3,3

level -- Arcane Impact (Rank 2)
    .talent 1,3,2,2

level -- Arcane Power (Rank 1)
    .talent 1,7,2,1

level -- Precision (Rank 1)
    .talent 3,1,3,1

level -- Precision (Rank 2)
    .talent 3,1,3,2

level -- Precision (Rank 3)
    .talent 3,1,3,3

level -- Incineration (Rank 1)
    .talent 2,1,2,1

level -- Incineration (Rank 2)
    .talent 2,1,2,2

level -- Incineration (Rank 3)
    .talent 2,1,2,3

level -- Incineration (Rank 4)
    .talent 2,1,2,4

level -- Incineration (Rank 5)
    .talent 2,1,2,5

level -- Accelerant (Rank 1)
    .talent 2,1,3,1

level -- Accelerant (Rank 2)
    .talent 2,1,3,2

level -- Accelerant (Rank 3)
    .talent 2,1,3,3

level -- Accelerant (Rank 4)
    .talent 2,1,3,4

level -- Accelerant (Rank 5)
    .talent 2,1,3,5

level -- Arcane Impact (Rank 3)
    .talent 1,3,2,3

level -- Wand Specialization (Rank 1)
    .talent 1,1,1,1

level -- Wand Specialization (Rank 2)
    .talent 1,1,1,2

level -- Arcane Geometry (Rank 1)
    .talent 1,3,1,1

level -- Arcane Geometry (Rank 2)
    .talent 1,3,1,2

level -- Arcane Shielding (Rank 1)
    .talent 1,4,1,1

level -- Arcane Shielding (Rank 2)
    .talent 1,4,1,2
]])
