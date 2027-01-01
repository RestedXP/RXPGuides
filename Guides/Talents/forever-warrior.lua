local _, addon = ...

if addon.player.class ~= "WARRIOR" or addon.game ~= "FOREVER" then return end

addon.talents.RegisterGuide([[
#name Protection 10-60
#minLevel 10
#maxLevel 60
#order 1

level -- Shield Specialization (Rank 1)
    .talent 3,1,2,1

level -- Shield Specialization (Rank 2)
    .talent 3,1,2,2

level -- Shield Specialization (Rank 3)
    .talent 3,1,2,3

level -- Shield Specialization (Rank 4)
    .talent 3,1,2,4

level -- Shield Specialization (Rank 5)
    .talent 3,1,2,5

level -- Improved Revenge (Rank 1)
    .talent 3,2,3,1

level -- Improved Revenge (Rank 2)
    .talent 3,2,3,2

level -- Improved Revenge (Rank 3)
    .talent 3,2,3,3

level -- Improved Thunder Clap (Rank 1)
    .talent 3,2,4,1

level -- Improved Thunder Clap (Rank 2)
    .talent 3,2,4,2

level -- Master of Defense (Rank 1)
    .talent 3,3,2,1

level -- Master of Defense (Rank 2)
    .talent 3,3,2,2

level -- Last Stand (Rank 1)
    .talent 3,3,1,1

level -- Improved Thunder Clap (Rank 3)
    .talent 3,2,4,3

level -- Improved Bloodrage (Rank 1)
    .talent 3,1,1,1

level -- Vanguard (Rank 1)
    .talent 3,4,2,1

level -- Improved Bloodrage (Rank 2)
    .talent 3,1,1,2

level -- Anticipation (Rank 1)
    .talent 3,2,1,1

level -- Anticipation (Rank 2)
    .talent 3,2,1,2

level -- Anticipation (Rank 3)
    .talent 3,2,1,3

level -- Concussion Blow (Rank 1)
    .talent 3,5,2,1

level -- Focused Rage (Rank 1)
    .talent 3,5,3,1

level -- Focused Rage (Rank 2)
    .talent 3,5,3,2

level -- Focused Rage (Rank 3)
    .talent 3,5,3,3

level -- Anticipation (Rank 4)
    .talent 3,2,1,4

level -- Bastion (Rank 1)
    .talent 3,6,3,1

level -- Bastion (Rank 2)
    .talent 3,6,3,2

level -- Bastion (Rank 3)
    .talent 3,6,3,3

level -- Bastion (Rank 4)
    .talent 3,6,3,4

level -- Bastion (Rank 5)
    .talent 3,6,3,5

level -- Shield Slam (Rank 1)
    .talent 3,7,2,1

level -- Cruelty (Rank 1)
    .talent 2,1,3,1

level -- Cruelty (Rank 2)
    .talent 2,1,3,2

level -- Cruelty (Rank 3)
    .talent 2,1,3,3

level -- Cruelty (Rank 4)
    .talent 2,1,3,4

level -- Cruelty (Rank 5)
    .talent 2,1,3,5

level -- Lingering Rage (Rank 1)
    .talent 2,2,2,1

level -- Lingering Rage (Rank 2)
    .talent 2,2,2,2

level -- Lingering Rage (Rank 3)
    .talent 2,2,2,3

level -- Lingering Rage (Rank 4)
    .talent 2,2,2,4

level -- Lingering Rage (Rank 5)
    .talent 2,2,2,5

level -- Enrage (Rank 1)
    .talent 2,3,4,1

level -- Enrage (Rank 2)
    .talent 2,3,4,2

level -- Enrage (Rank 3)
    .talent 2,3,4,3

level -- Enrage (Rank 4)
    .talent 2,3,4,4

level -- Enrage (Rank 5)
    .talent 2,3,4,5

level -- Deflection (Rank 1)
    .talent 1,1,2,1

level -- Deflection (Rank 2)
    .talent 1,1,2,2

level -- Deflection (Rank 3)
    .talent 1,1,2,3

level -- Deflection (Rank 4)
    .talent 1,1,2,4

level -- Deflection (Rank 5)
    .talent 1,1,2,5
]])
