local _, addon = ...

if addon.player.class ~= "SHAMAN" or addon.game ~= "FOREVER" then return end

addon.talents.RegisterGuide([[
#name Enhancement 10-60
#minLevel 10
#maxLevel 60
#order 1

level -- Thundering Strikes (Rank 1)
    .talent 2,1,2,1

level -- Thundering Strikes (Rank 2)
    .talent 2,1,2,2

level -- Thundering Strikes (Rank 3)
    .talent 2,1,2,3

level -- Thundering Strikes (Rank 4)
    .talent 2,1,2,4

level -- Thundering Strikes (Rank 5)
    .talent 2,1,2,5

level -- Mental Dexterity (Rank 1)
    .talent 2,2,2,1

level -- Mental Dexterity (Rank 2)
    .talent 2,2,2,2

level -- Mental Dexterity (Rank 3)
    .talent 2,2,2,3

level -- Improved Lightning Shield (Rank 1)
    .talent 2,2,3,1

level -- Improved Lightning Shield (Rank 2)
    .talent 2,2,3,2

level -- Shamanistic Focus (Rank 1)
    .talent 2,3,3,1

level -- Anticipation (Rank 1)
    .talent 2,3,4,1

level -- Anticipation (Rank 2)
    .talent 2,3,4,2

level -- Anticipation (Rank 3)
    .talent 2,3,4,3

level -- Elemental Weapons (Rank 1)
    .talent 2,3,1,1

level -- Stormstrike (Rank 1)
    .talent 2,4,3,1

level -- Improved Ghost Wolf (Rank 1)
    .talent 2,4,4,1

level -- Improved Ghost Wolf (Rank 2)
    .talent 2,4,4,2

level -- Flurry (Rank 1)
    .talent 2,4,2,1

level -- Flurry (Rank 2)
    .talent 2,4,2,2

level -- Improved Stormstrike (Rank 1)
    .talent 2,5,3,1

level -- Improved Stormstrike (Rank 2)
    .talent 2,5,3,2

level -- Spirit Weapons (Rank 1)
    .talent 2,5,1,1

level -- Mental Quickness (Rank 1)
    .talent 2,5,2,1

level -- Mental Quickness (Rank 2)
    .talent 2,5,2,2

level -- Maelstrom Weapon (Rank 1)
    .talent 2,6,3,1

level -- Tidal Focus (Rank 1)
    .talent 3,1,3,1

level -- Tidal Focus (Rank 2)
    .talent 3,1,3,2

level -- Tidal Focus (Rank 3)
    .talent 3,1,3,3

level -- Tidal Focus (Rank 4)
    .talent 3,1,3,4

level -- Tidal Focus (Rank 5)
    .talent 3,1,3,5

level -- Mindfulness (Rank 1)
    .talent 3,2,1,1

level -- Mindfulness (Rank 2)
    .talent 3,2,1,2

level -- Mindfulness (Rank 3)
    .talent 3,2,1,3

level -- Flurry (Rank 3)
    .talent 2,4,2,3

level -- Flurry (Rank 4)
    .talent 2,4,2,4

level -- Flurry (Rank 5)
    .talent 2,4,2,5

level -- Maelstrom Weapon (Rank 2)
    .talent 2,6,3,2

level -- Rage of the Farseer (Rank 1)
    .talent 2,7,2,1

level -- Maelstrom Weapon (Rank 3)
    .talent 2,6,3,3

level -- Maelstrom Weapon (Rank 4)
    .talent 2,6,3,4

level -- Maelstrom Weapon (Rank 5)
    .talent 2,6,3,5

level -- Elemental Weapons (Rank 2)
    .talent 2,3,1,2

level -- Elemental Weapons (Rank 3)
    .talent 2,3,1,3

level -- Improved Lightning Shield (Rank 3)
    .talent 2,2,3,3

level -- Concussion (Rank 1)
    .talent 1,1,3,1

level -- Concussion (Rank 2)
    .talent 1,1,3,2

level -- Concussion (Rank 3)
    .talent 1,1,3,3

level -- Concussion (Rank 4)
    .talent 1,1,3,4

level -- Concussion (Rank 5)
    .talent 1,1,3,5
]])
