local _, addon = ...

if addon.player.class ~= "PALADIN" or addon.game ~= "FOREVER" then return end

addon.talents.RegisterGuide([[
#name Protection 10-60
#minLevel 10
#maxLevel 60
#order 1

level -- Redoubt (Rank 1)
    .talent 2,1,3,1

level -- Redoubt (Rank 2)
    .talent 2,1,3,2

level -- Redoubt (Rank 3)
    .talent 2,1,3,3

level -- Redoubt (Rank 4)
    .talent 2,1,3,4

level -- Redoubt (Rank 5)
    .talent 2,1,3,5

level -- Precision (Rank 1)
    .talent 2,2,1,1

level -- Precision (Rank 2)
    .talent 2,2,1,2

level -- Precision (Rank 3)
    .talent 2,2,1,3

level -- Sacred Duty (Rank 1)
    .talent 2,2,4,1

level -- Sacred Duty (Rank 2)
    .talent 2,2,4,2

level -- Shield Specialization (Rank 1)
    .talent 2,3,3,1

level -- Shield Specialization (Rank 2)
    .talent 2,3,3,2

level -- Templar's Bulwark (Rank 1)
    .talent 2,3,1,1

level -- Toughness (Rank 1)
    .talent 2,3,4,1

level -- Toughness (Rank 2)
    .talent 2,3,4,2

level -- Swift Judgement (Rank 1)
    .talent 2,4,1,1

level -- Improved Righteous Fury (Rank 1)
    .talent 2,4,2,1

level -- Improved Righteous Fury (Rank 2)
    .talent 2,4,2,2

level -- Improved Righteous Fury (Rank 3)
    .talent 2,4,2,3

level -- Anticipation (Rank 1)
    .talent 2,4,3,1

level -- Holy Shield (Rank 1)
    .talent 2,5,2,1

level -- Reckoning (Rank 1)
    .talent 2,5,3,1

level -- Reckoning (Rank 2)
    .talent 2,5,3,2

level -- Reckoning (Rank 3)
    .talent 2,5,3,3

level -- Reckoning (Rank 4)
    .talent 2,5,3,4

level -- Reckoning (Rank 5)
    .talent 2,5,3,5

level -- Iron Creed (Rank 1)
    .talent 2,6,3,1

level -- Iron Creed (Rank 2)
    .talent 2,6,3,2

level -- Iron Creed (Rank 3)
    .talent 2,6,3,3

level -- Anticipation (Rank 2)
    .talent 2,4,3,2

level -- Shieldsworn (Rank 1)
    .talent 2,7,2,1

level -- Deflection (Rank 1)
    .talent 3,1,2,1

level -- Deflection (Rank 2)
    .talent 3,1,2,2

level -- Deflection (Rank 3)
    .talent 3,1,2,3

level -- Deflection (Rank 4)
    .talent 3,1,2,4

level -- Deflection (Rank 5)
    .talent 3,1,2,5

level -- Sanctified Judgement (Rank 1)
    .talent 3,2,3,1

level -- Sanctified Judgement (Rank 2)
    .talent 3,2,3,2

level -- Sanctified Judgement (Rank 3)
    .talent 3,2,3,3

level -- Conviction (Rank 1)
    .talent 3,2,2,1

level -- Conviction (Rank 2)
    .talent 3,2,2,2

level -- Pursuit of Justice (Rank 1)
    .talent 3,3,4,1

level -- Pursuit of Justice (Rank 2)
    .talent 3,3,4,2

level -- Conviction (Rank 3)
    .talent 3,2,2,3

level -- Improved Judgement (Rank 1)
    .talent 3,2,1,1

level -- Improved Judgement (Rank 2)
    .talent 3,2,1,2

level -- Sacred Arbiter (Rank 1)
    .talent 3,4,2,1

level -- Anticipation (Rank 3)
    .talent 2,4,3,3

level -- Anticipation (Rank 4)
    .talent 2,4,3,4

level -- Anticipation (Rank 5)
    .talent 2,4,3,5
]])

addon.talents.RegisterGuide([[
#name Retribution 10-60
#minLevel 10
#maxLevel 60
#order 2

level -- Benediction (Rank 1)
    .talent 3,1,3,1

level -- Benediction (Rank 2)
    .talent 3,1,3,2

level -- Benediction (Rank 3)
    .talent 3,1,3,3

level -- Benediction (Rank 4)
    .talent 3,1,3,4

level -- Benediction (Rank 5)
    .talent 3,1,3,5

level -- Sanctified Judgement (Rank 1)
    .talent 3,2,3,1

level -- Sanctified Judgement (Rank 2)
    .talent 3,2,3,2

level -- Sanctified Judgement (Rank 3)
    .talent 3,2,3,3

level -- Improved Judgement (Rank 1)
    .talent 3,2,1,1

level -- Improved Judgement (Rank 2)
    .talent 3,2,1,2

level -- Pursuit of Justice (Rank 1)
    .talent 3,3,4,1

level -- Pursuit of Justice (Rank 2)
    .talent 3,3,4,2

level -- Seal of Command (Rank 1)
    .talent 3,3,3,1

level -- Conviction (Rank 1)
    .talent 3,2,2,1

level -- Conviction (Rank 2)
    .talent 3,2,2,2

level -- Sacred Arbiter (Rank 1)
    .talent 3,4,2,1

level -- Two-Handed Weapon Specialization (Rank 1)
    .talent 3,4,4,1

level -- Two-Handed Weapon Specialization (Rank 2)
    .talent 3,4,4,2

level -- Two-Handed Weapon Specialization (Rank 3)
    .talent 3,4,4,3

level -- Conviction (Rank 3)
    .talent 3,2,2,3

level -- Repentance (Rank 1)
    .talent 3,5,2,1

level -- Vengeance (Rank 1)
    .talent 3,5,3,1

level -- Vengeance (Rank 2)
    .talent 3,5,3,2

level -- Vengeance (Rank 3)
    .talent 3,5,3,3

level -- Deflection (Rank 1)
    .talent 3,1,2,1

level -- Champion of the Light (Rank 1)
    .talent 3,6,3,1

level -- Champion of the Light (Rank 2)
    .talent 3,6,3,2

level -- Champion of the Light (Rank 3)
    .talent 3,6,3,3

level -- Champion of the Light (Rank 4)
    .talent 3,6,3,4

level -- Champion of the Light (Rank 5)
    .talent 3,6,3,5

level -- Unsealed Wrath (Rank 1)
    .talent 3,7,2,1

level -- Divine Strength (Rank 1)
    .talent 1,1,3,1

level -- Divine Strength (Rank 2)
    .talent 1,1,3,2

level -- Divine Strength (Rank 3)
    .talent 1,1,3,3

level -- Divine Strength (Rank 4)
    .talent 1,1,3,4

level -- Divine Strength (Rank 5)
    .talent 1,1,3,5

level -- Improved Seals (Rank 1)
    .talent 1,2,3,1

level -- Improved Seals (Rank 2)
    .talent 1,2,3,2

level -- Improved Seals (Rank 3)
    .talent 1,2,3,3

level -- Improved Seals (Rank 4)
    .talent 1,2,3,4

level -- Improved Seals (Rank 5)
    .talent 1,2,3,5

level -- Holy Conduit (Rank 1)
    .talent 1,3,3,1

level -- Divine Intellect (Rank 1)
    .talent 2,1,2,1

level -- Divine Intellect (Rank 2)
    .talent 2,1,2,2

level -- Divine Intellect (Rank 3)
    .talent 2,1,2,3

level -- Divine Intellect (Rank 4)
    .talent 2,1,2,4

level -- Divine Intellect (Rank 5)
    .talent 2,1,2,5

level -- Precision (Rank 1)
    .talent 2,2,1,1

level -- Precision (Rank 2)
    .talent 2,2,1,2

level -- Precision (Rank 3)
    .talent 2,2,1,3
]])
