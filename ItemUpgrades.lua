local _, addon = ...
local L = addon.locale.Get
local AceGUI = LibStub("AceGUI-3.0")

if not (addon.game == "CLASSIC" or addon.game == "TBC" or addon.game == "CATA" or
    addon.game == "FOREVER") then return end

local locale = GetLocale()

if not (locale == "enUS" or locale == "enGB" or locale == "frFR") then return end

local fmt, tinsert, ipairs, pairs, next, type, wipe, tonumber, strlower, smatch = string.format, table.insert, ipairs,
                                                                                  pairs, next, type, wipe, tonumber,
                                                                                  strlower, string.match

local GetCombatRatingBonusForCombatRatingValue = _G.GetCombatRatingBonusForCombatRatingValue
local UnitLevel = _G.UnitLevel
local AddTooltipPostCall = _G.TooltipDataProcessor and _G.TooltipDataProcessor.AddTooltipPostCall
local C_AuctionHouse = _G.C_AuctionHouse

local ItemArmorSubclass, ItemWeaponSubclass = Enum.ItemArmorSubclass, Enum.ItemWeaponSubclass
local IsPlayerSpellKnown = C_SpellBook and C_SpellBook.IsSpellKnown or _G.IsPlayerSpell
local GetSkillLineInfoByID = C_SkillInfo and C_SkillInfo.GetSkillLineInfoByID

local ARMOR_PROFICIENCIES = {
    [ItemArmorSubclass.Mail] = {spellID = 8737},
    [ItemArmorSubclass.Plate] = {spellID = 750}
}

local WEAPON_PROFICIENCIES = {
    [ItemWeaponSubclass.Axe1H] = {spellID = 196, skillLineID = 44},
    [ItemWeaponSubclass.Axe2H] = {spellID = 197, skillLineID = 172},
    [ItemWeaponSubclass.Bows] = {spellID = 264, skillLineID = 45},
    [ItemWeaponSubclass.Guns] = {spellID = 266, skillLineID = 46},
    [ItemWeaponSubclass.Mace1H] = {spellID = 198, skillLineID = 54},
    [ItemWeaponSubclass.Mace2H] = {spellID = 199, skillLineID = 160},
    [ItemWeaponSubclass.Polearm] = {spellID = 200, skillLineID = 229},
    [ItemWeaponSubclass.Sword1H] = {spellID = 201, skillLineID = 43},
    [ItemWeaponSubclass.Sword2H] = {spellID = 202, skillLineID = 55},
    [ItemWeaponSubclass.Staff] = {spellID = 227, skillLineID = 136},
    [ItemWeaponSubclass.Unarmed] = {spellID = 15590, skillLineID = 473},
    [ItemWeaponSubclass.Dagger] = {spellID = 1180, skillLineID = 173},
    [ItemWeaponSubclass.Thrown] = {spellID = 2567, skillLineID = 176},
    [ItemWeaponSubclass.Crossbow] = {spellID = 5011, skillLineID = 226}
}

addon.itemUpgrades = addon:NewModule("ItemUpgrades", "AceEvent-3.0")

local session = {
    isInitialized = false,

    -- Loaded stat weights for class
    -- Available spec weights, e.g. ele/enh or mageAoe/mageSingle
    specWeights = {},

    -- Active loaded stat weights
    activeStatWeights = {},

    -- Capturable regexes for tooltip parsing
    statsRegexes = {},

    -- Item stats cache
    itemCache = {},

    -- Track compatible
    equippableSlots = {},
    equippableArmor = {},
    equippableWeapons = {},

    weaponSlotToWeightKey = {},

    -- TODO handle thread-safe?
    comparisonTip = nil
}

-- TODO support spec awareness
-- Ignoring for now since overrides are rare and specific
local ITEM_WEIGHT_ADDITIONS = {
    ["DEATHKNIGHT"] = {},
    ["DRUID"] = {},
    ["HUNTER"] = {},
    ["MAGE"] = {},
    ["PALADIN"] = {},
    ["PRIEST"] = {},
    ["ROGUE"] = {},
    ["SHAMAN"] = {
        -- [4908] = 12 -- Additional 12 EP for testing
    },
    ["WARLOCK"] = {},
    ["WARRIOR"] = {}
}

local CLASS_MAP = {
    ["All"] = {
        ["Slot"] = {
            ["INVTYPE_HEAD"] = _G.INVSLOT_HEAD,
            ["INVTYPE_NECK"] = _G.INVSLOT_NECK,
            ["INVTYPE_SHOULDER"] = _G.INVSLOT_SHOULDER,
            ["INVTYPE_BODY"] = _G.INVSLOT_BODY,
            ["INVTYPE_CHEST"] = _G.INVSLOT_CHEST,
            ["INVTYPE_ROBE"] = _G.INVSLOT_CHEST,
            ["INVTYPE_WAIST"] = _G.INVSLOT_WAIST,
            ["INVTYPE_LEGS"] = _G.INVSLOT_LEGS,
            ["INVTYPE_FEET"] = _G.INVSLOT_FEET,
            ["INVTYPE_WRIST"] = _G.INVSLOT_WRIST,
            ["INVTYPE_HAND"] = _G.INVSLOT_HAND,
            ["INVTYPE_FINGER"] = {[_G.INVSLOT_FINGER1] = _G.INVSLOT_FINGER1, [_G.INVSLOT_FINGER2] = _G.INVSLOT_FINGER2},
            ["INVTYPE_TRINKET"] = {
                [_G.INVSLOT_TRINKET1] = _G.INVSLOT_TRINKET1,
                [_G.INVSLOT_TRINKET2] = _G.INVSLOT_TRINKET2
            },
            ["INVTYPE_CLOAK"] = _G.INVSLOT_BACK,
            ["INVTYPE_HOLDABLE"] = _G.INVSLOT_OFFHAND,
            ["INVTYPE_WEAPONMAINHAND"] = _G.INVSLOT_MAINHAND,
            ["INVTYPE_WEAPON"] = _G.INVSLOT_MAINHAND,
            ["INVTYPE_2HWEAPON"] = _G.INVSLOT_MAINHAND
        },
        ["ArmorType"] = {
            [ItemArmorSubclass.Generic] = true, -- Trinkets, rings, necks
            [ItemArmorSubclass.Cloth] = true -- Cloaks plus cloth armor
        },
        ["WeaponType"] = {[ItemWeaponSubclass.Generic] = true}
    },
    ["DEATHKNIGHT"] = {
        ["Slot"] = {
            ["INVTYPE_THROWN"] = _G.INVSLOT_RANGED,
            ["INVTYPE_RANGEDRIGHT"] = _G.INVSLOT_RANGED,
            ["INVTYPE_SHIELD"] = _G.INVSLOT_OFFHAND,
            ["INVTYPE_WEAPONOFFHAND"] = _G.INVSLOT_OFFHAND
        },
        ["ArmorType"] = {
            [ItemArmorSubclass.Leather] = true,
            [ItemArmorSubclass.Mail] = true,
            [ItemArmorSubclass.Plate] = true -- DK always 55+
        },
        ["WeaponType"] = {
            [ItemWeaponSubclass.Axe1H] = true,
            [ItemWeaponSubclass.Axe2H] = true,
            [ItemWeaponSubclass.Mace1H] = true,
            [ItemWeaponSubclass.Mace2H] = true,
            [ItemWeaponSubclass.Polearm] = function() return UnitLevel("player") >= 18 end,
            [ItemWeaponSubclass.Sword1H] = true,
            [ItemWeaponSubclass.Sword2H] = true,
            [ItemWeaponSubclass.Unarmed] = true
        }
    },
    ["DRUID"] = {
        ["Slot"] = {},
        ["ArmorType"] = {[ItemArmorSubclass.Leather] = true},
        ["WeaponType"] = {
            [ItemWeaponSubclass.Mace1H] = true,
            [ItemWeaponSubclass.Mace2H] = true,
            [ItemWeaponSubclass.Polearm] = function() return addon.game == "FOREVER" and UnitLevel("player") >= 20 end,
            [ItemWeaponSubclass.Staff] = true,
            [ItemWeaponSubclass.Unarmed] = true,
            [ItemWeaponSubclass.Dagger] = true
        }
    },
    ["HUNTER"] = {
        ["Slot"] = {
            ["INVTYPE_THROWN"] = _G.INVSLOT_RANGED,
            ["INVTYPE_RANGEDRIGHT"] = _G.INVSLOT_RANGED,
            ["INVTYPE_RANGED"] = _G.INVSLOT_RANGED,
            ["INVTYPE_WEAPONOFFHAND"] = function()
                return UnitLevel("player") >= 18 and _G.INVSLOT_OFFHAND or nil
            end
        },
        ["ArmorType"] = {
            [ItemArmorSubclass.Leather] = true,
            [ItemArmorSubclass.Mail] = function() return UnitLevel("player") >= 35 end
        },
        ["WeaponType"] = {
            [ItemWeaponSubclass.Axe1H] = true,
            [ItemWeaponSubclass.Axe2H] = true,
            [ItemWeaponSubclass.Bows] = true,
            [ItemWeaponSubclass.Guns] = true,
            [ItemWeaponSubclass.Polearm] = function() return UnitLevel("player") >= 18 end,
            [ItemWeaponSubclass.Sword1H] = true,
            [ItemWeaponSubclass.Sword2H] = true,
            [ItemWeaponSubclass.Staff] = true,
            [ItemWeaponSubclass.Unarmed] = true,
            [ItemWeaponSubclass.Dagger] = true,
            [ItemWeaponSubclass.Thrown] = addon.game == "FOREVER",
            [ItemWeaponSubclass.Crossbow] = true
        }
    },
    ["MAGE"] = {
        ["Slot"] = {["INVTYPE_RANGEDRIGHT"] = _G.INVSLOT_RANGED},
        ["ArmorType"] = {},
        ["WeaponType"] = {
            [ItemWeaponSubclass.Sword1H] = true,
            [ItemWeaponSubclass.Dagger] = true,
            [ItemWeaponSubclass.Staff] = true,
            [ItemWeaponSubclass.Wand] = true
        }
    },
    ["PALADIN"] = {
        ["Slot"] = {["INVTYPE_SHIELD"] = _G.INVSLOT_OFFHAND},
        ["ArmorType"] = {
            [ItemArmorSubclass.Shield] = true,
            [ItemArmorSubclass.Leather] = true,
            [ItemArmorSubclass.Mail] = true,
            [ItemArmorSubclass.Plate] = function() return UnitLevel("player") >= 35 end
        },
        ["WeaponType"] = {
            [ItemWeaponSubclass.Axe1H] = true,
            [ItemWeaponSubclass.Axe2H] = true,
            [ItemWeaponSubclass.Mace1H] = true,
            [ItemWeaponSubclass.Mace2H] = true,
            [ItemWeaponSubclass.Polearm] = function() return UnitLevel("player") >= 18 end,
            [ItemWeaponSubclass.Sword1H] = true,
            [ItemWeaponSubclass.Sword2H] = true
        }
    },
    ["PRIEST"] = {
        ["Slot"] = {["INVTYPE_RANGEDRIGHT"] = _G.INVSLOT_RANGED},
        ["ArmorType"] = {},
        ["WeaponType"] = {
            [ItemWeaponSubclass.Mace1H] = true,
            [ItemWeaponSubclass.Dagger] = true,
            [ItemWeaponSubclass.Staff] = true,
            [ItemWeaponSubclass.Wand] = true
        }
    },
    ["ROGUE"] = {
        ["Slot"] = {
            ["INVTYPE_THROWN"] = _G.INVSLOT_RANGED,
            ["INVTYPE_RANGEDRIGHT"] = _G.INVSLOT_RANGED,
            ["INVTYPE_RANGED"] = _G.INVSLOT_RANGED,
            ["INVTYPE_WEAPONOFFHAND"] = function()
                return UnitLevel("player") >= 10 and _G.INVSLOT_OFFHAND or nil
            end
        },
        ["ArmorType"] = {[ItemArmorSubclass.Leather] = true},
        ["WeaponType"] = {
            [ItemWeaponSubclass.Axe1H] = addon.game == "FOREVER",
            [ItemWeaponSubclass.Bows] = true,
            [ItemWeaponSubclass.Guns] = true,
            [ItemWeaponSubclass.Mace1H] = true,
            [ItemWeaponSubclass.Sword1H] = true,
            [ItemWeaponSubclass.Unarmed] = true,
            [ItemWeaponSubclass.Dagger] = true,
            [ItemWeaponSubclass.Thrown] = true,
            [ItemWeaponSubclass.Crossbow] = true
        }
    },
    ["SHAMAN"] = {
        ["Slot"] = {["INVTYPE_SHIELD"] = _G.INVSLOT_OFFHAND},
        ["ArmorType"] = {
            [ItemArmorSubclass.Shield] = true,
            [ItemArmorSubclass.Leather] = true,
            [ItemArmorSubclass.Mail] = function() return UnitLevel("player") >= 35 end
        },
        ["WeaponType"] = {
            [ItemWeaponSubclass.Axe1H] = true,
            [ItemWeaponSubclass.Axe2H] = true,
            [ItemWeaponSubclass.Mace1H] = true,
            [ItemWeaponSubclass.Mace2H] = true,
            [ItemWeaponSubclass.Staff] = true,
            [ItemWeaponSubclass.Unarmed] = true,
            [ItemWeaponSubclass.Dagger] = true
        }
    },
    ["WARLOCK"] = {
        ["Slot"] = {["INVTYPE_RANGEDRIGHT"] = _G.INVSLOT_RANGED},
        ["ArmorType"] = {},
        ["WeaponType"] = {
            [ItemWeaponSubclass.Sword1H] = true,
            [ItemWeaponSubclass.Dagger] = true,
            [ItemWeaponSubclass.Staff] = true,
            [ItemWeaponSubclass.Wand] = true
        }
    },
    ["WARRIOR"] = {
        ["Slot"] = {
            ["INVTYPE_THROWN"] = _G.INVSLOT_RANGED,
            ["INVTYPE_RANGEDRIGHT"] = _G.INVSLOT_RANGED,
            ["INVTYPE_SHIELD"] = _G.INVSLOT_OFFHAND,
            ["INVTYPE_WEAPONOFFHAND"] = function()
                return UnitLevel("player") >= 18 and _G.INVSLOT_OFFHAND or nil
            end
        },
        ["ArmorType"] = {
            [ItemArmorSubclass.Shield] = true,
            [ItemArmorSubclass.Leather] = true,
            [ItemArmorSubclass.Mail] = true,
            [ItemArmorSubclass.Plate] = function() return UnitLevel("player") >= 35 end
        },
        ["WeaponType"] = {
            [ItemWeaponSubclass.Axe1H] = true,
            [ItemWeaponSubclass.Axe2H] = true,
            [ItemWeaponSubclass.Bows] = true,
            [ItemWeaponSubclass.Guns] = true,
            [ItemWeaponSubclass.Mace1H] = true,
            [ItemWeaponSubclass.Mace2H] = true,
            [ItemWeaponSubclass.Polearm] = function() return UnitLevel("player") >= 18 end,
            [ItemWeaponSubclass.Sword1H] = true,
            [ItemWeaponSubclass.Sword2H] = true,
            [ItemWeaponSubclass.Staff] = true,
            [ItemWeaponSubclass.Unarmed] = true,
            [ItemWeaponSubclass.Thrown] = true,
            [ItemWeaponSubclass.Dagger] = true,
            [ItemWeaponSubclass.Crossbow] = true
        }
    }
}

-- Map quasi-friendly key from GSheet/StatWeights to regex-friendly value
-- GSheet or pretty name = Regex formatting
local KEY_TO_TEXT = {
    ['ITEM_MOD_STRENGTH_SHORT'] = _G.ITEM_MOD_STRENGTH,
    ['ITEM_MOD_AGILITY_SHORT'] = _G.ITEM_MOD_AGILITY,
    ['ITEM_MOD_INTELLECT_SHORT'] = _G.ITEM_MOD_INTELLECT,
    ['ITEM_MOD_STAMINA_SHORT'] = _G.ITEM_MOD_STAMINA,
    ['ITEM_MOD_SPIRIT_SHORT'] = _G.ITEM_MOD_SPIRIT,
    ['ITEM_MOD_HEALTH_REGEN_SHORT'] = _G.ITEM_MOD_HEALTH_REGEN,
    ['ITEM_MOD_POWER_REGEN0_SHORT'] = _G.ITEM_MOD_MANA_REGENERATION,
    ['ITEM_MOD_SPELL_HEALING_DONE'] = _G.ITEM_MOD_SPELL_HEALING_DONE,
    ['ITEM_MOD_HIT_SPELL_RATING_SHORT'] = _G.ITEM_MOD_HIT_SPELL_RATING,
    ['ITEM_MOD_CRIT_SPELL_RATING_SHORT'] = _G.ITEM_MOD_CRIT_SPELL_RATING,

    ['ITEM_MOD_RANGED_ATTACK_POWER_SHORT'] = _G.ITEM_MOD_RANGED_ATTACK_POWER,
    ['ITEM_MOD_DEFENSE_SKILL_RATING_SHORT'] = _G.ITEM_MOD_DEFENSE_SKILL_RATING

    -- Data in GetItemStats
    -- ['ITEM_MOD_SPELL_DAMAGE_DONE'] = { -- CANNOT BE TRUSTED, replaced by parsing STAT_SPELLDAMAGE
    --   _G.ITEM_MOD_SPELL_POWER, _G.ITEM_MOD_SPELL_DAMAGE_DONE
    -- },

    -- Wrong global variable for text, unable to find corresponding easily
    -- ['ITEM_MOD_HIT_RATING_SHORT'] = _G.ITEM_MOD_HIT_RATING,
    -- ['ITEM_MOD_CRIT_RATING_SHORT'] = _G.ITEM_MOD_CRIT_RATING,
    -- ['ITEM_MOD_DODGE_RATING_SHORT'] = _G.ITEM_MOD_DODGE_RATING,
    -- ['ITEM_MOD_PARRY_RATING_SHORT'] = _G.ITEM_MOD_PARRY_RATING
    -- ['ITEM_MOD_ATTACK_POWER_SHORT'] = _G.ITEM_MOD_ATTACK_POWER,
}

if addon.game == "CATA" then
    KEY_TO_TEXT['ITEM_MOD_MASTERY_RATING_SHORT'] = _G.ITEM_MOD_MASTERY_RATING

    KEY_TO_TEXT['ITEM_MOD_HIT_RANGED_RATING_SHORT'] = _G.ITEM_MOD_HIT_RANGED_RATING

    KEY_TO_TEXT['ITEM_MOD_CRIT_RANGED_RATING_SHORT'] = _G.ITEM_MOD_CRIT_RANGED_RATING
    KEY_TO_TEXT['ITEM_MOD_SPELL_PENETRATION_SHORT'] = _G.ITEM_MOD_SPELL_PENETRATION

    KEY_TO_TEXT['ITEM_MOD_HEALTH_REGEN_SHORT'] = _G.ITEM_MOD_HEALTH_REGEN
    KEY_TO_TEXT['ITEM_MOD_BLOCK_RATING_SHORT'] = _G.ITEM_MOD_BLOCK_RATING
    KEY_TO_TEXT['ITEM_MOD_RESILIENCE_RATING_SHORT'] = _G.ITEM_MOD_RESILIENCE_RATING
end

-- Keys only obtained from tooltip text parsing
-- Explicitly set regex
local OUT_OF_BAND_KEYS = {
    ['ITEM_MOD_CR_SPEED_SHORT'] = _G.ITEM_MOD_CR_SPEED_SHORT .. "%s+(%d+%.%d+)",
    ['ITEM_MOD_CRIT_RATING_SHORT'] = "%s+Improves your chance to get a critical strike by (%d+)%%.",
    ['ITEM_MOD_HIT_RATING_SHORT'] = "%s+Improves your chance to hit by (%d+)%%.",
    ['ITEM_MOD_DODGE_RATING_SHORT'] = "%s+Increases your chance to dodge an attack by (%d+)%%.",
    ['ITEM_MOD_PARRY_RATING_SHORT'] = "%s+Increases your chance to parry an attack by (%d+)%%.",
    ['ITEM_MOD_ATTACK_POWER_SHORT'] = "%s+%+(%d+)%s+" .. ITEM_MOD_ATTACK_POWER_SHORT,

    -- Stats cannot be trusted, explicitly parse
    -- Overrides ITEM_MOD_SPELL_DAMAGE_DONE built-in
    ['STAT_SPELLDAMAGE'] = {_G.ITEM_MOD_SPELL_POWER, _G.ITEM_MOD_SPELL_DAMAGE_DONE}
}

if addon.game == "FOREVER" then
    OUT_OF_BAND_KEYS['ITEM_MOD_ATTACK_POWER_SHORT'] = OUT_OF_BAND_KEYS['ITEM_MOD_ATTACK_POWER_SHORT'] .. "%s*%.?%s*$"
    OUT_OF_BAND_KEYS['ITEM_MOD_HIT_RATING_SHORT'] = nil
    -- Some crit effects are only available in the tooltip.
    OUT_OF_BAND_KEYS['ITEM_MOD_CRIT_RATING_SHORT'] = {
        "Improves your chance to get a [Cc]ritical [Ss]trike with [Ss]pells by (%d+[.,]?%d*)%%%s*%.?%s*$",
        "Improves your chance to get a [Cc]ritical [Ss]trike with [Mm]elee and [Rr]anged [Aa]ttacks by (%d+[.,]?%d*)%%%s*%.?%s*$"
    }
end

local WEAPON_SLOT_MAP = {
    ['2H'] = {['Slot'] = {["INVTYPE_2HWEAPON"] = _G.INVSLOT_MAINHAND}},
    ['MH'] = {['Slot'] = {["INVTYPE_WEAPON"] = _G.INVSLOT_MAINHAND, ["INVTYPE_WEAPONMAINHAND"] = _G.INVSLOT_MAINHAND}},
    ['OH'] = {['Slot'] = {["INVTYPE_WEAPON"] = _G.INVSLOT_OFFHAND, ["INVTYPE_WEAPONOFFHAND"] = _G.INVSLOT_OFFHAND}},
    ['RANGED'] = {
        ["Slot"] = {
            ["INVTYPE_THROWN"] = _G.INVSLOT_RANGED,
            ["INVTYPE_RANGED"] = _G.INVSLOT_RANGED,
            ["INVTYPE_RANGEDRIGHT"] = _G.INVSLOT_RANGED
        }
    }
}

-- Used for dpsWeights post-processing
local SPEED_SUFFIX_SLOT_MAP = {
    ['2H'] = _G.INVSLOT_MAINHAND,
    ['MH'] = _G.INVSLOT_MAINHAND,
    ['OH'] = _G.INVSLOT_OFFHAND,
    ['RANGED'] = _G.INVSLOT_RANGED
}

local SPEED_SUFFIX_NAME_MAP = {
    ['2H'] = _G.INVTYPE_2HWEAPON,
    ['MH'] = _G.INVTYPE_WEAPONMAINHAND,
    ['OH'] = _G.INVTYPE_WEAPONOFFHAND,
    ['RANGED'] = _G.INVTYPE_RANGED
}

-- Turn GSheet suffix
local SPELL_KIND_MAP = {
    -- SPELL_SCHOOL1_NAME = "STAT_SPELLDAMAGE_HOLY",
    [SPELL_SCHOOL2_NAME] = "STAT_SPELLDAMAGE_FIRE",
    [SPELL_SCHOOL3_NAME] = "STAT_SPELLDAMAGE_NATURE",
    [SPELL_SCHOOL4_NAME] = "STAT_SPELLDAMAGE_FROST",
    [SPELL_SCHOOL5_NAME] = "STAT_SPELLDAMAGE_SHADOW",
    [SPELL_SCHOOL6_NAME] = "STAT_SPELLDAMAGE_ARCANE"
}

local SPELL_KIND_MATCH = "Increases damage done by (%a+) spells and effects by up to (%d+)."

if locale == 'frFR' then
    SPELL_KIND_MATCH = "Augmente les dégâts infligés par les sorts et effets d?e?'? ?(%a+) de (%d+) au maximum."

    -- Comma decimal delimiter
    OUT_OF_BAND_KEYS['ITEM_MOD_CR_SPEED_SHORT'] = _G.ITEM_MOD_CR_SPEED_SHORT .. "%s+(%d+,%d+)"

    OUT_OF_BAND_KEYS['ITEM_MOD_CRIT_RATING_SHORT'] = "%s+Augmente vos chances d'infliger un coup critique de (%d+)%%."
    if OUT_OF_BAND_KEYS['ITEM_MOD_HIT_RATING_SHORT'] then
        OUT_OF_BAND_KEYS['ITEM_MOD_HIT_RATING_SHORT'] = "%s+Augmente vos chances de toucher de (%d+)%%."
    end
    OUT_OF_BAND_KEYS['ITEM_MOD_DODGE_RATING_SHORT'] = "%s+Augmente vos chances d'esquiver une attaque de (%d+)%%."
    OUT_OF_BAND_KEYS['ITEM_MOD_PARRY_RATING_SHORT'] = "%s+Augmente vos chances de parer une attaque de (%d+)%%."
end

if addon.game == "FOREVER" then
    OUT_OF_BAND_KEYS['ITEM_MOD_CR_SPEED_SHORT'] = _G.ITEM_MOD_CR_SPEED_SHORT .. "%s+(%d+[.,]?%d*)"

    if _G.DPS_TEMPLATE then
        local prefix, suffix = _G.DPS_TEMPLATE:match("^(.-)%%[%d%.]*[fgs](.*)$")
        if prefix then
            OUT_OF_BAND_KEYS['ITEM_MOD_DAMAGE_PER_SECOND_SHORT'] =
                prefix:gsub("([^%w%s])", "%%%1") .. "(%d+[.,]?%d*)" .. suffix:gsub("([^%w%s])", "%%%1")
        end
    end
end

local SPEC_MAP = {
    ["WARRIOR"] = {[1] = "Arms", [2] = "Fury", [3] = "Protection"},
    ["PALADIN"] = {[1] = "Holy", [2] = "Protection", [3] = "Retribution"},
    ["HUNTER"] = {[1] = "Beast Mastery", [2] = "Marksmanship", [3] = "Survival"},
    ["ROGUE"] = {[1] = "Assassination", [2] = "Combat", [3] = "Subtlety"},
    ["PRIEST"] = {[1] = "Discipline", [2] = "Holy", [3] = "Shadow"},
    ["SHAMAN"] = {[1] = "Elemental", [2] = "Enhancement", [3] = "Restoration"},
    ["MAGE"] = {[1] = "Arcane", [2] = "Fire", [3] = "Frost"},
    ["WARLOCK"] = {[1] = "Affliction", [2] = "Demonology", [3] = "Destruction"},
    ["DRUID"] = {[1] = "Balance", [2] = "Feral Combat", [4] = "Restoration"},
    ["DEATHKNIGHT"] = {[1] = "Blood", [2] = "Frost", [4] = "Unholy"}
}

-- Setup reverse lookup in session.weaponSlotToWeightKey
for weaponKey, d in pairs(WEAPON_SLOT_MAP) do
    if not d.Slot then
        addon.error("Incomplete WEAPON_SLOT_MAP slot data for", weaponKey)
        return
    end

    for itemEquipLoc, _ in pairs(d.Slot) do
        if not session.weaponSlotToWeightKey[itemEquipLoc] then session.weaponSlotToWeightKey[itemEquipLoc] = {} end

        -- ['INVTYPE_WEAPON'] = { "MH", "OH" }
        tinsert(session.weaponSlotToWeightKey[itemEquipLoc], weaponKey)
    end
end

local function regexify(input)
    -- Replace '%s' with '(%d+)' to match numbers
    -- Remove leading control characters on stats
    return input:gsub("%%[ds]", "(%%d%+)"):gsub("^%%c", '')
end

-- Maps regex global string with stat rating key
-- Turn descriptive text into number friendly regexes
local function KeyToRegex(keyString)
    if session.statsRegexes[keyString] then return session.statsRegexes[keyString] end

    local regex = KEY_TO_TEXT[keyString]
    -- Return nil for keys without mappings
    if not regex then return end

    if type(regex) == "table" then
        for i, _ in ipairs(regex) do regex[i] = regexify(regex[i]) end
    else
        regex = regexify(regex)
    end

    session.statsRegexes[keyString] = regex

    return regex
end

local function prettyPrintRatio(ratio)
    if not ratio then return "NaN" end

    local percentage

    if ratio == 1 then
        return '100%'
    elseif ratio > 0 then
        percentage = ((ratio * 100) - 100)
    elseif ratio == 0 then
        return '0%'
    else -- < 0
        percentage = (ratio * 100)
    end

    return fmt("%.2f%%", percentage)
end

local function IsWeaponSlot(itemEquipLoc)
    return itemEquipLoc == 'INVTYPE_WEAPON' or itemEquipLoc == 'INVTYPE_RANGED' or itemEquipLoc == 'INVTYPE_2HWEAPON' or
               itemEquipLoc == 'INVTYPE_WEAPONMAINHAND' or itemEquipLoc == 'INVTYPE_WEAPONOFFHAND' or itemEquipLoc ==
               'INVTYPE_THROWN' or itemEquipLoc == 'INVTYPE_RANGEDRIGHT'
end

local function IsMeleeSlot(itemEquipLoc)
    return itemEquipLoc == 'INVTYPE_WEAPON' or itemEquipLoc == 'INVTYPE_2HWEAPON' or itemEquipLoc ==
               'INVTYPE_WEAPONMAINHAND' or itemEquipLoc == 'INVTYPE_WEAPONOFFHAND'
end

local function enableTotalEPLines(itemData, lines)
    if itemData.dpsWeights then -- IsWeaponSlot equivalent
        for suffix, data in pairs(itemData.dpsWeights) do
            tinsert(lines, fmt("  Total EP (%s): %.2f", SPEED_SUFFIX_NAME_MAP[suffix], data.totalWeight))
        end
    else -- Armor
        tinsert(lines, fmt("  Total EP: %.2f", itemData.totalWeight))
    end
end

local function TooltipSetItem(tooltip, data)
    if not addon.settings.profile.enableItemUpgrades or not addon.settings.profile.enableTips or
        addon.settings.profile.disableUpgradeTooltip then return end

    local itemLink, itemData
    if data then
        if tooltip ~= GameTooltip and tooltip ~= ItemRefTooltip and tooltip ~= ShoppingTooltip1 then return end

        itemLink = data.hyperlink

        if not itemLink and data.guid then
            itemLink = addon.GetItemLinkByGUID(data.guid)
        end

        if not itemLink and data.id then
            itemData = addon.GetItemData(data.id)
            itemLink = itemData and itemData.itemLink
        end
    elseif tooltip.GetItem then
        _, itemLink = tooltip:GetItem()
    end

    if not itemLink then return end
    -- print("TooltipSetItem", tooltip:GetName(), itemLink)

    itemData = addon.itemUpgrades:GetItemData(itemLink, tooltip)
    if not (itemData and itemData.totalWeight) then return end

    local lines = {}
    -- Exclude addon text when looking at an equipped item
    --  Unless enableTotalEP
    if addon.IsEquippedItem(itemLink) then
        if addon.settings.profile.enableTotalEP then
            enableTotalEPLines(itemData, lines)

            if #lines > 0 then
                tooltip:AddLine(fmt("%s - %s", addon.title, _G.ITEM_UPGRADE))

                for _, line in ipairs(lines) do tooltip:AddLine(line) end
            end
        end

        return
    end

    local statComparisons = addon.itemUpgrades:CompareItemWeight(itemLink, tooltip)

    -- Effectively only used when an item downgrade
    -- TODO when weapons have stats, this may be a problem
    if not statComparisons or next(statComparisons) == nil then
        if addon.settings.profile.enableTotalEP then
            enableTotalEPLines(itemData, lines)

            if #lines > 0 then
                tooltip:AddLine(fmt("%s - %s SC", addon.title, _G.ITEM_UPGRADE))

                for _, line in ipairs(lines) do tooltip:AddLine(line) end
            end
        end

        return
    end

    local lineText

    for _, statsData in ipairs(statComparisons) do
        lineText = nil

        if IsWeaponSlot(statsData.itemEquipLoc) then
            for suffix in pairs(itemData.dpsWeights or {}) do
                if SPEED_SUFFIX_SLOT_MAP[suffix] == statsData.SlotCompared then
                    if statsData.Ratio then
                        lineText = fmt("  %s (%s): %s / +%.2f EP", statsData.ItemLink, SPEED_SUFFIX_NAME_MAP[suffix],
                                       prettyPrintRatio(statsData.Ratio), statsData.WeightIncrease)
                    elseif statsData.ItemLink == _G.EMPTY then
                        lineText = fmt("  %s (%s): +%.2f EP", _G.EMPTY, SPEED_SUFFIX_NAME_MAP[suffix],
                                       statsData.WeightIncrease)
                    end

                    if lineText and statsData.debug then lineText = fmt("%s (%s)", lineText, statsData.debug) end
                    break
                end
            end
        elseif statsData.Ratio then
            lineText = fmt("  %s: %s / +%.2f EP", statsData.ItemLink, prettyPrintRatio(statsData.Ratio),
                           statsData.WeightIncrease)
        elseif statsData.ItemLink == _G.EMPTY then
            lineText = fmt("  %s: +%s EP", _G.EMPTY, statsData.WeightIncrease)
        end

        if lineText then tinsert(lines, lineText) end
    end

    if #lines > 0 then
        tooltip:AddLine(fmt("%s - %s", addon.title, _G.ITEM_UPGRADE))

        if addon.settings.profile.enableTotalEP then enableTotalEPLines(itemData, lines) end

        for _, line in ipairs(lines) do tooltip:AddLine(line) end
    end

    if not data then tooltip:Show() end
end

function addon.itemUpgrades:UpdateSlotMap()

    session.equippableSlots = CLASS_MAP["All"]["Slot"]
    for k, v in pairs(CLASS_MAP[addon.player.class]["Slot"]) do
        if type(v) == "function" then v = v() end
        session.equippableSlots[k] = v
    end

    session.equippableArmor = CLASS_MAP["All"]["ArmorType"]
    for k, v in pairs(CLASS_MAP[addon.player.class]["ArmorType"]) do
        if type(v) == "function" then v = v() end
        session.equippableArmor[k] = v
    end

    session.equippableWeapons = CLASS_MAP["All"]["WeaponType"]
    for k, v in pairs(CLASS_MAP[addon.player.class]["WeaponType"]) do
        if type(v) == "function" then v = v() end
        session.equippableWeapons[k] = v
    end
end

function addon.itemUpgrades:Setup()
    if not addon.settings.profile.enableTips or
        not (addon.settings.profile.enableItemUpgrades or addon.settings.profile.enableActiveItemUpgrades) then return end
    if addon.player.level == addon.player.maxlevel then return end

    self:UpdateSlotMap()
    if not self:LoadStatWeights() or not self:ActivateSpecWeights() then return end
    session.itemCache = {}

    -- Only register events and hookScript once
    if session.isInitialized then
        addon.v2.events:RefreshInventory()
        return
    end

    if addon.settings.profile.enableActiveItemUpgrades then
        self:UpdateProficiencies()
        self.recommendedItems = {}
        self:RegisterEvent("SKILL_LINES_CHANGED", "ScheduleProficiencyUpdate")
        self:RegisterEvent("SPELLS_CHANGED", "ScheduleProficiencyUpdate")
    end

    self:RegisterEvent("PLAYER_LEVEL_UP")

    local lookup
    -- Only load stats coming from GSheet
    for key, _ in pairs(session.activeStatWeights) do
        -- print("Checking", key)
        lookup = KeyToRegex(key)
        if lookup then
            -- print("Match loaded", lookup)
            session.statsRegexes[key] = lookup
        end

    end

    -- Add out-of-band (aka hackery) stat parsing
    for key, regex in pairs(OUT_OF_BAND_KEYS) do session.statsRegexes[key] = regex end

    if addon.game == "FOREVER" and AddTooltipPostCall then
        AddTooltipPostCall(Enum.TooltipDataType.Item, TooltipSetItem)
    else
        GameTooltip:HookScript("OnTooltipSetItem", TooltipSetItem)
        ItemRefTooltip:HookScript("OnTooltipSetItem", TooltipSetItem)

        if ShoppingTooltip1 then ShoppingTooltip1:HookScript("OnTooltipSetItem", TooltipSetItem) end
    end

    session.isInitialized = true

    self.AH:Setup()
    addon.v2.events:RefreshInventory()
end

-- Reset cache on levelup
function addon.itemUpgrades:PLAYER_LEVEL_UP(_, level)
    if level == addon.player.maxlevel then
        self.recommendedItems = nil
        addon.UpdateItemFrame()
        return
    end

    self:Setup()
end

function addon.itemUpgrades:LoadStatWeights()
    if not addon.statWeights then return end

    local newWeights = {}

    local guideMode = addon.settings.profile.hardcore and "HARDCORE" or "SPEEDRUN"

    -- TODO chance this doesn't evaluate properly on PLAYER_LEVEL_UP event
    local playerLevel = UnitLevel("player")

    for dbTitle, data in pairs(addon.statWeights) do
        if data.MAX_LEVEL <= data.MIN_LEVEL then
            addon.comms.PrettyPrint("Invalid min (%s) and max %s level for for %s", data.MIN_LEVEL, data.MAX_LEVEL,
                                    dbTitle)
        end

        if strupper(data.Class) == addon.player.class and strupper(data.Kind) == guideMode and playerLevel >=
            data.MIN_LEVEL and playerLevel <= data.MAX_LEVEL then
            newWeights[data.Spec or data.Class] = data

            -- print("Loaded statWeights", data.Title)
            -- print("Loaded statWeights, level:", playerLevel, data.MIN_LEVEL, data.MAX_LEVEL)
        end
    end

    for spec, data in pairs(newWeights) do
        for kind, value in pairs(data) do
            -- Optimization: remove all 0 stats

            if tonumber(value) and value == 0 then
                -- print("Removed", spec .. ':' .. kind)
                data[kind] = nil
            end
        end

        -- SoD
        if addon.player.season == 3 and data['ITEM_MOD_SPIRIT_SHORT'] then
            if addon.player.class == "PRIEST" then
                data['ITEM_MOD_SPIRIT_SHORT'] = data['ITEM_MOD_SPIRIT_SHORT'] * 0.75
            else
                data['ITEM_MOD_SPIRIT_SHORT'] = data['ITEM_MOD_SPIRIT_SHORT'] * 0.5
            end
        end
    end

    session.specWeights = newWeights

    return session.specWeights ~= nil
end

local function getSpec()
    -- Classes with className as spec only have one (Rogue, Warrior), use that
    if session.specWeights[addon.player.class] then return addon.player.class end

    -- if addon.settings.profile.enableTalentGuides then
    --     -- Difficult/impossible to map talent guide
    --     -- RXPCData.activeTalentGuide == "Rogue - Hardcore Rogue 10-60"
    -- end

    -- Calculate most likely spec
    local pointsSpent
    local guessedSpec = {index = nil, count = 0}

    for tabIndex = 1, _G.GetNumTalentTabs(false) do
        -- id, name, description, icon, pointsSpent, background, previewPointsSpent, isUnlocked
        local arg3
        _, _, arg3, _, pointsSpent = _G.GetTalentTabInfo(tabIndex)

        if type(arg3) == "number" then pointsSpent = arg3 end

        if pointsSpent > guessedSpec.count then
            guessedSpec.index = tabIndex
            guessedSpec.count = pointsSpent
        end
    end

    local specName
    -- No tabs found with > 0 talents, likely fresh character
    if guessedSpec.index then
        specName = SPEC_MAP[addon.player.class][guessedSpec.index]

        addon.comms.PrettyDebug("ItemUpgrades, spec guessed as %s", specName)
    end

    -- If calculated spec has no weights, then class is unsupported
    -- Likely exited earlier with Rogue/Warrior in this scenario then
    if session.specWeights[specName] then return specName end

    -- If no class-wide spec and no talents, then fallback to arbitrarily pick the first loaded spec
    specName, _ = next(session.specWeights)

    -- Returns first specName, or nil
    return specName
end

-- Always run after LoadStatWeights
function addon.itemUpgrades:ActivateSpecWeights()
    if not session.specWeights then return end

    local spec
    if addon.game == "FOREVER" then
        spec = addon.settings.profile.itemUpgradeSpec
        if not session.specWeights[spec] then
            spec = next(session.specWeights)
            if spec then addon.settings.profile.itemUpgradeSpec = spec end
        end
    else
        spec = getSpec()

        -- Uninitialized spec, so set to calculated value
        if not addon.settings.profile.itemUpgradeSpec then
            addon.settings.profile.itemUpgradeSpec = spec
        elseif addon.settings.profile.itemUpgradeSpec ~= spec then
            -- Handle spec name changes
            if not session.specWeights[addon.settings.profile.itemUpgradeSpec] then
                addon.settings.profile.itemUpgradeSpec = spec
            end

            -- Chosen talents don't match itemUpgradeSpec
            -- Leave alone as is, don't spam user if there's a mismatch
            addon.comms.PrettyDebug("ItemUpgrades selected spec (%s) differs from calculated spec (%s)",
                                    addon.settings.profile.itemUpgradeSpec, spec)
        end

        spec = addon.settings.profile.itemUpgradeSpec
        if not spec then return end
    end

    session.activeStatWeights = session.specWeights[spec]

    if not session.activeStatWeights then return end

    addon.comms.PrettyDebug("Activating spec weights for %s", spec)
    session.activeStatWeights.extraWeight = ITEM_WEIGHT_ADDITIONS[addon.player.class] or {}

    return session.activeStatWeights ~= nil
end

function addon.itemUpgrades:GetSpecWeights()
    local options = {}
    for k, _ in pairs(session.specWeights) do options[k] = k end

    -- No current support for class, spec, etc
    if next(options) == nil then return end

    return options
end

-- ITEM_SET_NAME = "%s (%d/%d)";
local SET_BONUS_MATCH = "(%w+)%s+%((%d+)/(%d+)%)"

local function GetTooltipLines(tooltip, baseItemData)
    local textLines = {}
    -- print("GetTooltipLines, tooltip", tooltip:GetName(), tooltip:NumLines())

    -- Something went wrong
    if not tooltip or not tooltip.NumLines or tooltip:NumLines() == 0 then return end

    local regions = {tooltip:GetRegions()}
    local rText
    local setMatch = {}

    for _, r in ipairs(regions) do
        rText = r:IsObjectType("FontString") and r:GetText()
        -- A partial scan could miss stats and cache an incorrect score.
        if addon.IsSecretValue(rText) then return end

        if rText then
            -- print("GetTooltipLines, regions", rText)

            -- Set bonus, so stop gathering lines past set bonus
            if baseItemData and baseItemData.setID then
                -- print("GetTooltipLines, checking for set bonus line '" .. rText .. "'")
                setMatch = {smatch(rText, SET_BONUS_MATCH)}

                if setMatch[1] and setMatch[2] and setMatch[3] then
                    -- print("GetTooltipLines, aborting at set bonuses", rText)
                    break
                end
            end

            tinsert(textLines, rText)
        end
    end
    return textLines
end

local function GetComparisonTip()
    if session.comparisonTip then return session.comparisonTip end

    session.comparisonTip = CreateFrame("GameTooltip", "RXPItemUpgradesComparison", nil, "GameTooltipTemplate")
    session.comparisonTip:SetOwner(WorldFrame, "ANCHOR_NONE")
    session.comparisonTip:AddFontStrings(session.comparisonTip:CreateFontString("$parentTextLeft1", nil,
                                                                                "GameTooltipText"),
                                         session.comparisonTip:CreateFontString("$parentTextRight1", nil,
                                                                                "GameTooltipText"))

    return session.comparisonTip
end

local function IsWeaponTrained(itemSubTypeID)
    if addon.game == "CATA" then return true, true end

    local proficiency = WEAPON_PROFICIENCIES[itemSubTypeID]
    if not proficiency then return true, true end

    local trained
    if GetSkillLineInfoByID then
        local skill = GetSkillLineInfoByID(proficiency.skillLineID)
        trained = skill ~= nil and skill.rank > 0
    else
        trained = IsPlayerSpellKnown(proficiency.spellID)
    end

    return trained, trained or addon.settings.profile.allowUntrainedWeaponRecommendations
end

function addon.itemUpgrades:ScheduleProficiencyUpdate()
    if session.updatePending or not self.recommendedItems then return end

    session.updatePending = true
    C_Timer.After(10, function()
        session.updatePending = nil

        self:UpdateProficiencies()
    end)
end

function addon.itemUpgrades:UpdateProficiencies()
    local hasChanges = false

    local function setTrained(proficiency, isTrained)
        if proficiency.isTrained == isTrained then return end

        proficiency.isTrained = isTrained
        hasChanges = true

        if isTrained and self.recommendedItems then RXPCData.dismissedUpgrades = nil end
    end

    for _, proficiency in pairs(ARMOR_PROFICIENCIES) do
        setTrained(proficiency, IsPlayerSpellKnown(proficiency.spellID))
    end

    for itemSubTypeID, proficiency in pairs(WEAPON_PROFICIENCIES) do
        setTrained(proficiency, IsWeaponTrained(itemSubTypeID))
    end

    local canDualWield = CanDualWield()
    if session.canDualWield ~= canDualWield then
        session.canDualWield = canDualWield
        hasChanges = true
        if canDualWield and self.recommendedItems then RXPCData.dismissedUpgrades = nil end
    end

    if hasChanges and self.recommendedItems then addon.v2.events:RefreshInventory() end
end

function addon.itemUpgrades:AddRecommendedItem(item)
    if not item.bag or not session.equippableSlots[addon.GetItemEquipInfo(item.id)] then return end

    local itemLink = addon.GetItemLink(item.bag, item.slot)
    local itemData = itemLink and self:GetItemData(itemLink)
    if not itemData or itemData.itemMinLevel > addon.player.level then return end

    local isWeapon = IsWeaponSlot(itemData.itemEquipLoc)
    local proficiencies = isWeapon and WEAPON_PROFICIENCIES or ARMOR_PROFICIENCIES
    local proficiency = proficiencies[itemData.itemSubTypeID]
    if proficiency and not proficiency.isTrained then return end

    local canEquipOffhand = not isWeapon or session.canDualWield
    local bestGain, equipSlot = 0
    for _, comparison in ipairs(self:CompareItemWeight(itemLink) or {}) do
        if comparison.WeightIncrease > bestGain and
            (comparison.SlotCompared ~= _G.INVSLOT_OFFHAND or canEquipOffhand) then
            bestGain, equipSlot = comparison.WeightIncrease, comparison.SlotCompared
        end
    end
    if not equipSlot then return end

    local guid = addon.GetItemGUID(item.bag, item.slot)
    if not guid then return end

    item.guid, item.itemLink, item.equipSlot = guid, itemLink, equipSlot
    tinsert(self.recommendedItems, item)
end

function addon.itemUpgrades:UpdateRecommendedItems(inventory)
    if not self.recommendedItems then return end
    wipe(self.recommendedItems)

    for _, item in ipairs(inventory) do self:AddRecommendedItem(item) end
end

local function IsUsableByPlayer(itemSubTypeID, itemEquipLoc)
    if type(itemSubTypeID) ~= "number" then return end
    if type(itemEquipLoc) ~= "string" then return end

    if IsWeaponSlot(itemEquipLoc) then
        if not session.equippableWeapons[itemSubTypeID] then return end
        local _, recommendable = IsWeaponTrained(itemSubTypeID)
        if not recommendable then return end
    elseif not session.equippableArmor[itemSubTypeID] then
        return
    end

    return true
end

local function CalculateDPSWeight(itemData, stats)
    -- Example:
    -- itemData = {
    --    ['itemEquipLoc'] = 'INVTYPE_RANGED',
    --    ...
    -- }
    -- stats = {
    --    ['ITEM_MOD_DAMAGE_PER_SECOND_SHORT'] = 12.3456789,
    --    ...
    -- }
    local dpsWeights = {}

    -- Shield gets here from being INVTYPE_OFFHAND
    if itemData.itemEquipLoc == "INVTYPE_SHIELD" then return end

    if not stats or not stats['ITEM_MOD_CR_SPEED_SHORT'] then
        addon.comms.PrettyDebug("itemUpgrades CalculateDPSWeight, Speed property required %s",
                                itemData and itemData['itemLink'])
        return nil
    end

    local itemEquipLoc = itemData.itemEquipLoc
    local speedWeightKey, speedWeightModifier, dpsWeight, speedKindWeight, dpsWeightModifier

    -- Look through weaponSlotToWeightKey for all kinds associated with itemEquipLoc
    -- - which then gives the WEAPON_SLOT_MAP key for weight lookup
    -- weaponSlotToWeightKey['INVTYPE_WEAPON'] = { "MH", "OH" }
    for _, keySuffix in ipairs(session.weaponSlotToWeightKey[itemEquipLoc] or {}) do
        if itemEquipLoc == 'INVTYPE_RANGED' or itemEquipLoc == 'INVTYPE_THROWN' or itemEquipLoc == 'INVTYPE_RANGEDRIGHT' then

            dpsWeightModifier = session.activeStatWeights['ITEM_MOD_DAMAGE_PER_SECOND_SHORT_RANGED']
        else
            dpsWeightModifier = session.activeStatWeights['ITEM_MOD_DAMAGE_PER_SECOND_SHORT']
        end

        if dpsWeightModifier and dpsWeightModifier > 0 then
            dpsWeight = stats['ITEM_MOD_DAMAGE_PER_SECOND_SHORT'] * dpsWeightModifier
        else
            dpsWeight = stats['ITEM_MOD_DAMAGE_PER_SECOND_SHORT'] -- * 1
        end

        -- Lookup speed weight key with kind suffix (MH, OH, RANGED, 2H)
        speedWeightKey = 'ITEM_MOD_CR_SPEED_SHORT_' .. keySuffix
        speedWeightModifier = session.activeStatWeights[speedWeightKey]

        -- Prevent multiplication by 0
        if not speedWeightModifier or speedWeightModifier == 0 then speedWeightModifier = 1 end

        -- Exclude Off-hand comparison before trained
        if keySuffix == "OH" and not session.equippableSlots['INVTYPE_WEAPONOFFHAND'] then
            -- print("Untrained OH")
        elseif speedWeightModifier then
            speedKindWeight = stats['ITEM_MOD_CR_SPEED_SHORT'] * speedWeightModifier

            -- (DPS * 1_DPS_WEIGHT) + (SPEED * WEAPON_WEIGHT)
            dpsWeights[keySuffix] = {['totalWeight'] = dpsWeight + speedKindWeight, ['speedWeight'] = speedKindWeight}
        else -- Weapon speed irrelevant, likely a caster
            dpsWeights[keySuffix] = {['totalWeight'] = dpsWeight, ['speedWeight'] = 0.00}
        end
    end

    return dpsWeights
end

local function CalculateSpellWeight(stats, tooltipTextLines)
    -- Example:
    -- stats = {
    --    ['ITEM_MOD_SPELL_DAMAGE_DONE'] = 12, -- Always 1 lower than tooltip shows
    --    ...
    -- }

    -- No spellpower weights for class
    if not (session.activeStatWeights['STAT_SPELLDAMAGE'] or session.activeStatWeights['ITEM_MOD_SPELL_POWER']) then
        return 0
    end

    local schoolStatWeight, totalStatWeight = 0, 0
    local schoolKey, schoolName, spellPower

    -- Check all tooltip lines for regex matches
    for _, line in ipairs(tooltipTextLines) do
        -- print("CalculateSpellWeight (", line, ")")
        schoolName, spellPower = smatch(line, SPELL_KIND_MATCH)

        if schoolName then
            schoolKey = SPELL_KIND_MAP[strlower(schoolName)]

            -- print("Matched schoolName", strlower(schoolName), schoolKey, spellPower)
            if session.activeStatWeights[schoolKey] and session.activeStatWeights[schoolKey] > 0 then

                -- ITEM_MOD_SPELL_DAMAGE_DONE cannot be trusted, byRef add parsed stats
                stats[schoolKey] = spellPower
                schoolStatWeight = spellPower * session.activeStatWeights[schoolKey]

                totalStatWeight = totalStatWeight + schoolStatWeight
            end
        end
    end

    -- Not a magic school, return default weighting
    -- ITEM_MOD_SPELL_DAMAGE_DONE cannot be trusted, e.g. 40 Shadow + 40 Frost == 78 ITEM_MOD_SPELL_DAMAGE_DONE
    if totalStatWeight == 0 and stats['STAT_SPELLDAMAGE'] then -- Legacy block
        -- print("STAT_SPELLDAMAGE: Not a magic school", stats['STAT_SPELLDAMAGE'])
        -- ITEM_MOD_SPELL_DAMAGE_DONE cannot be trusted without validation
        -- Set spellPower stat to built-in stat after verifying no school
        stats['STAT_SPELLDAMAGE'] = stats['ITEM_MOD_SPELL_DAMAGE_DONE'] + 1

        return stats['STAT_SPELLDAMAGE'] * session.activeStatWeights['STAT_SPELLDAMAGE']

    elseif totalStatWeight == 0 and stats['ITEM_MOD_SPELL_POWER'] then -- Anniversary/Era/SoD/Cata
        -- print("ITEM_MOD_SPELL_POWER: Not a magic school", stats['ITEM_MOD_SPELL_POWER'])
        -- Set spellPower stat to built-in stat after verifying no school
        stats['STAT_SPELLDAMAGE'] = stats['ITEM_MOD_SPELL_POWER'] + 1

        return stats['STAT_SPELLDAMAGE'] *
                   (session.activeStatWeights['STAT_SPELLDAMAGE'] or session.activeStatWeights['ITEM_MOD_SPELL_POWER'])
    end

    return totalStatWeight
end

function addon.itemUpgrades:GetItemData(itemLink, tooltip)
    if not itemLink or type(itemLink) ~= "string" then
        -- print("addon.itemUpgrades:GetItemData, itemLink string required", itemLink)
        return
    end

    if session.itemCache[itemLink] then
        if session.itemCache[itemLink].unusable then return end
        -- print("Returning cached weight", itemLink, session.itemCache[itemLink].totalWeight)
        return session.itemCache[itemLink]
    end

    local itemData = addon.GetItemData(itemLink)
    if not itemData then return end
    local itemEquipLoc, itemSubTypeID = itemData.itemEquipLoc, itemData.itemSubTypeID

    -- Not an equippable item
    if not itemEquipLoc or itemEquipLoc == "" or itemEquipLoc == "INVTYPE_AMMO" or itemEquipLoc == "INVTYPE_BAG" or
        itemEquipLoc == "INVTYPE_NON_EQUIP_IGNORE" then return end

    itemData.itemLink = itemLink
    if not IsUsableByPlayer(itemSubTypeID, itemEquipLoc) and not
        (tooltip and addon.settings.profile.debug and IsWeaponSlot(itemEquipLoc) and
         session.equippableWeapons[itemSubTypeID] and not IsWeaponTrained(itemSubTypeID)) then
        itemData.unusable = true

        if not IsWeaponSlot(itemEquipLoc) then session.itemCache[itemLink] = itemData end

        return itemData
    end

    if addon.game == "CLASSIC" then
        -- Classic: itemLevel is generally 5 levels highter than required
        if itemData.itemMinLevel > addon.player.level + 5 or itemData.itemLevel > addon.player.level + 10 then return end
    else
        if itemData.itemMinLevel > addon.player.level + 5 then return end
    end

    -- Need itemID for easier code lookups
    local itemID = addon.GetItemID(itemLink)
    if not itemID then return end

    -- Exclude skinning knife, mining pick, and blacksmith hammer
    if itemID == 7005 or itemID == 2901 or itemID == 5956 then return end

    -- Parse API stats first before processing tooltip text
    local stats = addon.GetItemStats(itemLink)

    -- Failed to query stats, wait for next run
    if stats == nil then
        -- print("failed to retrieve stats", itemEquipLoc)
        return
    end

    -- Forever returns rating points, while its stat weights use percentage points.
    if addon.game == "FOREVER" then
        if stats.ITEM_MOD_HIT_RATING_SHORT then
            stats.ITEM_MOD_HIT_RATING_SHORT =
                GetCombatRatingBonusForCombatRatingValue(_G.CR_HIT_MELEE, stats.ITEM_MOD_HIT_RATING_SHORT)
        end
        if stats.ITEM_MOD_CRIT_RATING_SHORT then
            stats.ITEM_MOD_CRIT_RATING_SHORT =
                GetCombatRatingBonusForCombatRatingValue(_G.CR_CRIT_MELEE, stats.ITEM_MOD_CRIT_RATING_SHORT)
        end
    end

    local totalWeight = 0
    local statWeight, tooltipTextLines

    if session.activeStatWeights and session.activeStatWeights.extraWeight and
        session.activeStatWeights.extraWeight[itemID] then
        totalWeight = session.activeStatWeights.extraWeight[itemID]
    end

    itemData.itemID = itemID

    -- Parse tooltip for all additional stats
    if tooltip then
        tooltipTextLines = GetTooltipLines(tooltip, itemData)
    else -- If not tooltip, set hidden comparison tooltip
        tooltip = GetComparisonTip()

        if not tooltip then
            -- print("Comparisontip failure")
            return
        end

        -- Note: Calling this function with the same link which is currently shown, will close the Tooltip.
        tooltip:SetHyperlink(itemLink)
        -- print("RXPItemUpgradesComparison:SetHyperlink", itemLink)

        tooltipTextLines = GetTooltipLines(tooltip, itemData)
        -- Would bug out if cache is reset or invalidated
        tooltip:ClearLines()
    end

    if not tooltipTextLines then return end

    local match1, match2, patterns

    -- Will be more stat weighted keys than tooltip lines
    -- Use larger dataset as parent loop
    for key, regex in pairs(session.statsRegexes) do
        if not stats[key] then
            patterns = type(regex) == "table" and regex

            -- Check all tooltip lines for regex matches
            for _, line in ipairs(tooltipTextLines) do
                -- print("Checking tooltip line", i, line)

                if patterns then
                    for _, r in ipairs(patterns) do
                        -- print("Parsing table", i, line, "for", r)
                        match1, match2 = smatch(line, r)

                        -- Only expect one number per line, so ignore if double match
                        if match1 and not match2 then
                            -- print("Extracted multi-match", tonumber(match1), "from", line)
                            stats[key] = tonumber(match1) or tonumber((match1:gsub(",", ".", 1)))
                        end
                    end
                else
                    -- print("Parsing not-table", i, line, "for", regex)
                    match1, match2 = smatch(line, regex)

                    -- Only expect one number per line, so ignore if double match
                    if match1 and not match2 then
                        -- print("Extracted", tonumber(match1), "from", line)
                        -- If no match, try EU , -> . for numbers
                        stats[key] = tonumber(match1) or tonumber((match1:gsub(",", "%.", 1)))
                    end
                end
            end
        end
    end

    -- After parsing API data and tooltip text, add up stat weights
    for key, value in pairs(stats) do
        -- print("Weighting stat", key, "value", value)

        -- Weapon DPS only comes back as a single stat/key
        if key == 'ITEM_MOD_DAMAGE_PER_SECOND_SHORT' then
            -- CalculateDPSWeight requires speed pulled from text

            itemData.dpsWeights = CalculateDPSWeight(itemData, stats)
            -- print("Key", key, "Value", value, "weighted at", statWeight)
            -- If weapon DPS fails to parse, return nil
            if not itemData.dpsWeights then
                -- print("CalculateDPSWeight return nil", itemData.itemLink)
                return
            end
            statWeight = nil

            -- dpsWeights is evaluated later, based on slot comparison wich this level doesn't know about
            -- totalWeight = statWeight + dpsWeight
        elseif key == 'ITEM_MOD_SPELL_DAMAGE_DONE' or key == 'ITEM_MOD_SPELL_POWER' then
            -- ITEM_MOD_SPELL_DAMAGE_DONE is terrible, but it's built-in so key off that to parse spell damage
            statWeight = CalculateSpellWeight(stats, tooltipTextLines)
            -- print("Spell: Key", key, "Value", value, "weighted at", statWeight)

            -- If fails to parse, return nil instead of misallocating to all spellpower
            if not statWeight then
                -- print("CalculateSpellWeight return nil", itemData.itemLink)
                return
            end

            totalWeight = totalWeight + statWeight
        elseif session.activeStatWeights[key] then -- Only calculate values explicitly configured

            statWeight = value * session.activeStatWeights[key]
            totalWeight = totalWeight + statWeight

            -- print("General: Key", key, "Value", value, "weighted at", statWeight)
        end
    end

    itemData.totalWeight = addon.Round(totalWeight, 6)
    itemData.stats = stats

    -- TODO validate edge cases or failures before return
    if not IsWeaponSlot(itemEquipLoc) or IsWeaponTrained(itemSubTypeID) then
        session.itemCache[itemLink] = itemData
    end

    return itemData
end

function addon.itemUpgrades:CalculateWeaponWeight(itemData, slotComparisonId)
    if not itemData.dpsWeights then return -1 end

    for suffix, dpsData in pairs(itemData.dpsWeights or {}) do
        if slotComparisonId == SPEED_SUFFIX_SLOT_MAP[suffix] then
            -- print("CalculateWeaponWeight, suffix", suffix, slotComparisonId, itemData.totalWeight + dpsData.totalWeight)

            return itemData.totalWeight + dpsData.totalWeight
        end
    end

    return -1
end

-- return ratio, weight, debugMsg
function addon.itemUpgrades:GetEquippedComparisonRatio(equippedItemLink, comparedData, slotComparisonId)
    if not comparedData or not equippedItemLink then return nil, -1, "invalid parameters" end

    -- Load equipped item into hidden tooltip for parsing
    local equippedData = self:GetItemData(equippedItemLink, nil)

    if not equippedData then return nil, -1, "not equippedData" end

    local equippedWeight, comparedWeight

    -- _G.INVSLOT_RANGED, _G.INVSLOT_OFFHAND, _G.INVSLOT_MAINHAND
    -- MH / OH have more complex handling, requires DPS calculations here
    if IsWeaponSlot(equippedData.itemEquipLoc) then
        equippedWeight = self:CalculateWeaponWeight(equippedData, slotComparisonId)
        comparedWeight = self:CalculateWeaponWeight(comparedData, slotComparisonId)
    else
        equippedWeight = equippedData.totalWeight
        comparedWeight = comparedData.totalWeight
    end

    -- If -1, then failed to calculate speed/DPS EP
    if equippedWeight < 0 or comparedWeight < 0 then
        return nil, -1, _G.UNKNOWN
    elseif equippedWeight == 0 then
        return 1.0, comparedWeight, _G.EMPTY
    elseif comparedWeight == 0 then
        return nil, 0, _G.EMPTY
    elseif comparedWeight > equippedWeight then
        return comparedWeight / equippedWeight, comparedWeight - equippedWeight, 'upgrade'
    elseif comparedWeight < equippedWeight then
        -- Item upgrade being negative is confusing and difficult to represent accurately, ignore
        -- return -1 * comparedWeight / equippedWeight
        -- Display 'downgrade' when debugging
        return nil, -1, 'downgrade'
    elseif comparedWeight == equippedWeight then
        return nil, 0, 'equal'
    end

    return nil, -1, _G.UNKNOWN
end

-- nil if same item
-- % change otherwise
function addon.itemUpgrades:CompareItemWeight(itemLink, tooltip)
    local comparedData = self:GetItemData(itemLink, tooltip)

    -- Failed to load (wait for next try) or not equippable
    if not comparedData then
        -- print("CompareItemWeight: Failed to query comparedStats", itemLink)
        return nil, "query failed"
    end
    if comparedData.unusable then return end

    -- Not an equippable item
    if not comparedData.itemEquipLoc then
        -- print("CompareItemWeight: not comparedData.itemEquipLoc")
        return nil, "not itemEquipLoc"
    end
    -- print("comparedData.itemEquipLoc", comparedData.itemEquipLoc)

    local statComparisons = {
        -- { ['Ratio'] = 1.23, ['WeightIncrease'] = 23.4, ['ItemLink'] = 'item:1234', ['itemEquipLoc'] = itemEquipLoc },
    }
    local equippedItemLink, ratio, weightIncrease, debug
    local slotNamesToCompare = {}

    if type(session.equippableSlots[comparedData.itemEquipLoc]) == "table" then
        -- print("is multi-slot", comparedData.itemEquipLoc)
        slotNamesToCompare = session.equippableSlots[comparedData.itemEquipLoc]
    else
        slotNamesToCompare[comparedData.itemEquipLoc] = session.equippableSlots[comparedData.itemEquipLoc]
    end

    -- if 1H weapon, check OH if INVTYPE_WEAPONOFFHAND, add to slot comparisons
    if comparedData.itemEquipLoc == 'INVTYPE_WEAPON' and session.equippableSlots['INVTYPE_WEAPONOFFHAND'] then
        slotNamesToCompare['INVTYPE_WEAPONOFFHAND'] = session.equippableSlots['INVTYPE_WEAPONOFFHAND']
    end

    -- Check applicable slots
    -- Will be 1 for most and 1-2 for rings
    for itemEquipLoc, slotId in pairs(slotNamesToCompare) do
        -- print("Stack2.2, CompareItemWeight pairs(slotNamesToCompare)", slotId or itemEquipLoc)
        equippedItemLink = addon.GetEquippedItemLink(slotId or itemEquipLoc)

        if comparedData.itemEquipLoc == "INVTYPE_2HWEAPON" and
            addon.GetItemEquipInfo(equippedItemLink) ~= "INVTYPE_2HWEAPON" then
            return statComparisons
        end

        if comparedData.itemLink == equippedItemLink then
            -- Same item, so not an upgrade
            ratio = nil
            debug = 'same'
            weightIncrease = nil
        elseif (not equippedItemLink or equippedItemLink == "") and
            (slotId ~= _G.INVSLOT_OFFHAND or
             addon.GetItemEquipInfo(addon.GetEquippedItemLink(_G.INVSLOT_MAINHAND)) ~= "INVTYPE_2HWEAPON") then
            ratio = nil
            debug = _G.EMPTY
            equippedItemLink = _G.EMPTY
            weightIncrease = IsWeaponSlot(comparedData.itemEquipLoc) and
                                 self:CalculateWeaponWeight(comparedData, slotId) or comparedData.totalWeight
        else
            ratio, weightIncrease, debug = self:GetEquippedComparisonRatio(equippedItemLink, comparedData, slotId)
        end

        -- Even if ratio nil, add to comparisons for upstream handling based on debug value
        if ratio or equippedItemLink == _G.EMPTY or equippedItemLink == _G.NONE then
            if addon.settings.profile.debug and IsWeaponSlot(comparedData.itemEquipLoc) and
                not IsWeaponTrained(comparedData.itemSubTypeID) then
                debug = "untrained"
            end

            tinsert(statComparisons, {
                ['Ratio'] = ratio,
                ['WeightIncrease'] = weightIncrease or 0,
                ['ItemLink'] = equippedItemLink or _G.UNKNOWN, -- Pass "Unknown" for debugging
                ['itemEquipLoc'] = itemEquipLoc, -- Is actually slotID for rings/trinkets
                ['SlotCompared'] = slotId, -- Track slotId number for weapon display later
                ['debug'] = addon.settings.profile.debug and debug
            })
        end

    end

    return statComparisons
end

function addon.itemUpgrades.Test()
    local itemData
    local testData = {
        ['CLASSIC'] = {
            ['WARRIOR'] = {16886, 7719, 9379, 9479, 12927, 12929, 12963, 18298, 11907, 13052, 20703},
            ['SHAMAN'] = {892, 14136, 16923, 6324, 209671}
        },
        ['CATA'] = {['WARRIOR'] = {11820, 35042, 35916, 63827, 66884, 66933}, ['SHAMAN'] = {14136, 16923, 199329}}
    }

    addon.itemUpgrades.testItems = {}
    for _, itemID in pairs(testData[addon.game][addon.player.class]) do
        print('----- ' .. itemID)
        itemData = addon.itemUpgrades:GetItemData("item:" .. itemID)

        if itemData then addon.itemUpgrades.testItems[itemData.itemID] = itemData end

        if addon.settings.profile.debug and itemData then
            for key, value in pairs(itemData) do print('  ', key, value) end
            print('  stats:')
            for key, value in pairs(itemData.stats) do print('  - ', key, value) end
        end
    end
end

local CanSendAuctionQuery, QueryAuctionItems, SetSelectedAuctionItem = _G.CanSendAuctionQuery, _G.QueryAuctionItems,
                                                                       _G.SetSelectedAuctionItem
local GetNumAuctionItems, GetAuctionItemLink, GetAuctionItemInfo = _G.GetNumAuctionItems, _G.GetAuctionItemLink,
                                                                   _G.GetAuctionItemInfo
local time = _G.time

local AuctionFilterButtons = {["Weapons"] = 1, ["Armor"] = 2}
local AHCacheVersion = 1
local AHCacheTTL = 1200

local ahSession = {
    isInitialized = false,
    infoItemsReceived = {}, -- takes itemID, not itemLinks
    pendingItemInfo = {},

    -- Cannot cache to RXPCData, because comparisons are mutable and embedded in weighting
    scanData = {},

    scanPage = 0,
    scanResults = 0,
    scanType = AuctionFilterButtons["Armor"],
    scanStatus = {scanType = _G.AUCTION_CATEGORY_ARMOR},
    cancelRequested = false,
    isScanning = false,
    scanCancelled = false,
    scanGeneration = 0,

    selectedRow = nil
}

local function clearAHSelection()
    if ahSession.selectedRow then ahSession.selectedRow:UnlockHighlight() end

    ahSession.selectedRow = nil
    ahSession.buyoutSearch = nil

    if ahSession.displayFrame and ahSession.displayFrame.buyButton then ahSession.displayFrame.buyButton:Disable() end
end

local function invalidateAHCallbacks()
    ahSession.scanGeneration = ahSession.scanGeneration + 1
    ahSession.refreshQueued = nil
end

local function getAHCache()
    local cache = RXPCData and RXPCData.itemUpgradeAHCache
    if not cache or cache.version ~= AHCacheVersion or not cache.createdAt or time() - cache.createdAt > AHCacheTTL or
        cache.class ~= addon.player.class or cache.level ~= addon.player.level or cache.spec ~=
        (addon.settings.profile.itemUpgradeSpec or false) then

        if RXPCData then RXPCData.itemUpgradeAHCache = nil end

        return
    end

    local slotId, equippedItemLink
    for _, slotData in pairs(session.equippableSlots) do
        if type(slotData) == "table" then
            for _, nestedSlotId in pairs(slotData) do
                equippedItemLink = addon.GetEquippedItemLink(nestedSlotId) or false

                if not cache.gear or cache.gear[nestedSlotId] ~= equippedItemLink then
                    RXPCData.itemUpgradeAHCache = nil

                    return
                end
            end
        else
            slotId = slotData
            equippedItemLink = addon.GetEquippedItemLink(slotId) or false

            if not cache.gear or cache.gear[slotId] ~= equippedItemLink then
                RXPCData.itemUpgradeAHCache = nil

                return
            end
        end
    end

    if cache.results and cache.results["INVTYPE_2HWEAPON"] then
        if addon.GetItemEquipInfo(cache.gear[_G.INVSLOT_MAINHAND]) ~= "INVTYPE_2HWEAPON" then
            cache.results["INVTYPE_2HWEAPON"] = nil
        end
    end

    return cache
end

local function resetAHScanResults(keepCache)
    invalidateAHCallbacks()
    clearAHSelection()
    ahSession.scanData = {}
    ahSession.pendingItemInfo = {}
    ahSession.bestAnalysis = nil

    if RXPCData and not keepCache then RXPCData.itemUpgradeAHCache = nil end
end

local function resetAHScanProgress()
    ahSession.sentQuery = false
    ahSession.scanPage = 0
    ahSession.scanResults = 0
    ahSession.scanType = AuctionFilterButtons["Armor"]
    ahSession.scanStatus.scanType = _G.AUCTION_CATEGORY_ARMOR
    ahSession.scanStatus.totalAuctions = 0
    ahSession.cancelRequested = false
    ahSession.isScanning = false
    if ahSession.displayFrame and ahSession.displayFrame.SearchStatus then ahSession.displayFrame.SearchStatus:Hide() end
end

local function setAHScanButton(text, enabled)
    local button = ahSession.displayFrame and ahSession.displayFrame.searchButton
    if not button then return end

    button:SetText(text)
    if enabled then
        button:Enable()
    else
        button:Disable()
    end
end

local function getAHCancelledTitle(hasResults)
    local duration = _G.SPELL_DURATION_UNTIL_CANCELLED
    local cancelled = duration and duration:match("^%S+%s+(.+)$") or _G.CANCEL
    local title = fmt("%s %s", _G.SEARCH, cancelled)

    if hasResults and _G.AVAILABLE and _G.KBASE_SEARCH_RESULTS then
        return fmt("%s - %s %s", title, _G.AVAILABLE, _G.KBASE_SEARCH_RESULTS)
    end

    return title
end

local function finishAHScan(cancelled, failureTitle)
    resetAHScanProgress()
    ahSession.scanCancelled = cancelled

    local ah = addon.itemUpgrades.AH
    if ah.forever then
        ah.forever.UpdateSearchButton()
    else
        setAHScanButton(_G.SEARCH, true)
    end

    local hasResults = next(ahSession.scanData) ~= nil
    local title = failureTitle or (cancelled and getAHCancelledTitle(hasResults) or ahSession.scanStatus.baseTitle)
    if ahSession.displayFrame then
        if C_AuctionHouse and ahSession.displayFrame:GetParent() == _G.AuctionHouseFrame then
            if ahSession.displayFrame:IsVisible() then _G.AuctionHouseFrame:SetTitle(title) end
        else
            ahSession.displayFrame.Title:SetText(title)
        end
    end

    if hasResults or not cancelled then
        if not failureTitle then ah:Analyze() end
        ah:DisplayEmbeddedResults(not failureTitle)
    end
end

addon.itemUpgrades.AH = addon:NewModule("ItemUpgradesAH", "AceEvent-3.0")

function addon.itemUpgrades.AH:Setup()
    if not addon.settings.profile.enableItemUpgradesAH or addon.game == "CATA" then return end

    if ahSession.isInitialized then return end

    self:RegisterEvent("AUCTION_HOUSE_SHOW")
    self:RegisterEvent("AUCTION_HOUSE_CLOSED")

    self:RegisterEvent("GET_ITEM_INFO_RECEIVED")
    if self.forever then
        self.forever:Setup()
    else
        self:RegisterEvent("AUCTION_ITEM_LIST_UPDATE")
    end

    ahSession.isInitialized = true
end

function addon.itemUpgrades.AH:AUCTION_HOUSE_SHOW() self:CreateEmbeddedGui() end

function addon.itemUpgrades.AH:AUCTION_HOUSE_CLOSED()

    -- Reset session
    invalidateAHCallbacks()
    clearAHSelection()
    resetAHScanProgress()
    ahSession.scanCancelled = false
    setAHScanButton(_G.SEARCH, true)
    if ahSession.displayFrame then ahSession.displayFrame.Title:SetText(ahSession.scanStatus.baseTitle) end
    if self.forever and ahSession.displayFrame then ahSession.displayFrame:Hide() end
end

-- Fired when GetItemInfo queries the server for an uncached item and the reponse has arrived.
function addon.itemUpgrades.AH:GET_ITEM_INFO_RECEIVED(_, itemID, success)
    if not success then return end

    if ahSession.infoItemsReceived[itemID] then return end

    -- If item queried, it's probably applicable to ItemUpgrades, so build and cache
    -- TODO ensure no infinite loop
    addon.itemUpgrades:GetItemData("item:" .. itemID)
    ahSession.infoItemsReceived[itemID] = true

    if not ahSession.pendingItemInfo[itemID] then return end

    ahSession.pendingItemInfo[itemID] = nil

    if ahSession.refreshQueued or ahSession.isScanning or ahSession.sentQuery then return end

    local scanGeneration = ahSession.scanGeneration
    ahSession.refreshQueued = scanGeneration
    C_Timer.After(0, function()
        if ahSession.refreshQueued == scanGeneration then ahSession.refreshQueued = nil end
        if scanGeneration ~= ahSession.scanGeneration or ahSession.isScanning or ahSession.sentQuery then return end

        addon.itemUpgrades.AH:Analyze()

        if ahSession.displayFrame and ahSession.displayFrame:IsShown() then
            addon.itemUpgrades.AH:DisplayEmbeddedResults()
        end
    end)
end

function addon.itemUpgrades.AH:SearchForBuyoutItem(itemData)
    if not (itemData and itemData.Name) then return end

    if self.forever then return self.forever.SearchForBuyoutItem(itemData) end

    if not _G.AuctionFrame:IsShown() then return end

    if _G.BrowseResetButton then _G.BrowseResetButton:Click() end

    _G.BrowseName:SetText('"' .. itemData.Name .. '"')

    if itemData.ItemLevel then
        _G.BrowseMinLevel:SetText(itemData.ItemLevel)
        _G.BrowseMaxLevel:SetText(itemData.ItemLevel)
    end

    -- Sort to make item very likely on first page
    -- sortTable, sortColumn, oppositeOrder
    _G.AuctionFrame_SetSort("list", "bid", false)
    _G.AuctionFrameTab1:Click()

    -- Pre-populates UI, so let user retry if server overloaded
    if CanSendAuctionQuery() then
        ahSession.buyoutSearch = itemData
        _G.AuctionFrameBrowse_Search()
    end

    -- Results get processed async by AUCTION_ITEM_LIST_UPDATE
end

local function findItemAuction(itemData)
    local resultCount = GetNumAuctionItems("list")
    local itemLink, buyoutPrice, itemID

    for i = 1, resultCount do
        itemLink = GetAuctionItemLink("list", i)

        -- name, texture, count, quality, canUse, level, levelColHeader, minBid, minIncrement, buyoutPrice, bidAmount, highBidder, bidderFullName, owner, ownerFullName, saleStatus, itemId, hasAllInfo = GetAuctionItemInfo(type, index)
        _, _, _, _, _, _, _, _, _, buyoutPrice, _, _, _, _, _, _, itemID, _ = GetAuctionItemInfo("list", i)
        if itemID == itemData.ItemID and itemLink == itemData.ItemLink and buyoutPrice == itemData.BuyoutMoney then
            ahSession.buyoutSearch = nil
            SetSelectedAuctionItem("list", i)
            return
        end
    end

    if resultCount > 0 and _G.BrowseNextPageButton:IsEnabled() then
        _G.BrowseNextPageButton:Click()
    else
        ahSession.buyoutSearch = nil
    end
end

-- Triggers each time the scroll panel is updated
-- Scrolling, initial population
-- Blizzard's standard auction house view overcomes this problem by reacting to AUCTION_ITEM_LIST_UPDATE and re-querying the items.
function addon.itemUpgrades.AH:AUCTION_ITEM_LIST_UPDATE()
    if ahSession.buyoutSearch then
        findItemAuction(ahSession.buyoutSearch)
        return
    end

    if not ahSession.sentQuery then return end

    local resultCount, totalAuctions = GetNumAuctionItems("list")
    ahSession.scanStatus.totalAuctions = totalAuctions
    -- print("AUCTION_ITEM_LIST_UPDATE", resultCount, totalAuctions)

    setAHScanButton(_G.CANCEL, not ahSession.cancelRequested)

    if resultCount == 0 or totalAuctions == 0 then
        ahSession.sentQuery = false
        ahSession.scanPage = 0

        if ahSession.cancelRequested then
            finishAHScan(true)
            return
        end

        if ahSession.scanType == AuctionFilterButtons["Armor"] then
            ahSession.scanType = AuctionFilterButtons["Weapons"] -- weapons
            ahSession.scanResults = 0

            ahSession.scanStatus.scanType = _G.AUCTION_CATEGORY_WEAPONS
            self:Scan(0)
        else
            finishAHScan(false)
        end

        return
    end

    local itemLink
    local name, texture, level, buyoutPrice, itemID, scanData

    for i = 1, resultCount do
        itemLink = GetAuctionItemLink("list", i)

        -- name, texture, count, quality, canUse, level, levelColHeader, minBid, minIncrement, buyoutPrice, bidAmount, highBidder, bidderFullName, owner, ownerFullName, saleStatus, itemId, hasAllInfo = GetAuctionItemInfo(type, index)
        name, texture, _, _, _, level, _, _, _, buyoutPrice, _, _, _, _, _, _, itemID, _ = GetAuctionItemInfo("list", i)

        if itemLink and itemID and buyoutPrice and buyoutPrice > 0 then
            scanData = ahSession.scanData[itemLink]
            if not scanData or buyoutPrice < scanData.lowestPrice then
                ahSession.scanData[itemLink] = {
                    name = name,
                    lowestPrice = buyoutPrice,
                    itemID = itemID,
                    level = level,
                    itemIcon = texture
                }
            end
        end
    end

    ahSession.sentQuery = false

    ahSession.scanPage = ahSession.scanPage + 1

    ahSession.scanResults = ahSession.scanResults + resultCount

    if ahSession.scanStatus.totalAuctions > 0 and ahSession.scanResults > 0 then
        local percentage = addon.Round(ahSession.scanResults / ahSession.scanStatus.totalAuctions, 2) * 100
        percentage = math.floor(math.min(percentage, 100) + 0.5)

        ahSession.displayFrame.Title:SetText(fmt("%s - %s (%d%%)", ahSession.scanStatus.baseTitle,
                                                 ahSession.scanStatus.scanType, percentage))
    end

    if ahSession.cancelRequested then
        finishAHScan(true)
    else
        self:Scan(0)
    end
end

function addon.itemUpgrades.AH:Scan(retries, maxRetries, scanGeneration)
    scanGeneration = scanGeneration or ahSession.scanGeneration
    if scanGeneration ~= ahSession.scanGeneration or not ahSession.isScanning then return end

    retries = retries or 0
    maxRetries = maxRetries or math.huge
    if ahSession.cancelRequested or retries >= maxRetries then
        finishAHScan(true)
        return
    end

    -- Prevent double calls
    if ahSession.sentQuery then return end

    if self.forever then return self.forever.Scan(retries, maxRetries, scanGeneration) end

    if not AuctionCategories or not CanSendAuctionQuery() then
        -- print("addon.itemUpgrades.AH:Scan() - queued", ahSession.scanPage, ahSession.scanType)

        C_Timer.After(0.5, function() self:Scan(retries + 1, maxRetries, scanGeneration) end)
        return
    end
    -- print("addon.itemUpgrades.AH:Scan()", ahSession.scanType, ahSession.scanPage)

    ahSession.sentQuery = true

    -- text, minLevel, maxLevel, page, usable, rarity, getAll, exactMatch, filterData
    QueryAuctionItems("", addon.player.level - 5, addon.player.level, ahSession.scanPage, true,
                      Enum.ItemQuality.Uncommon, false, false, AuctionCategories[ahSession.scanType].filters)
end

local function calculate(itemLink, scanData)
    if scanData.lowestPrice <= 0 then return end
    local itemDataLink = scanData.itemKey and itemLink or "item:" .. scanData.itemID
    local itemData = session.itemCache[itemDataLink] or
                     addon.itemUpgrades:GetItemData(itemDataLink)

    if not itemData then
        ahSession.pendingItemInfo[scanData.itemID] = true
        return
    end

    ahSession.pendingItemInfo[scanData.itemID] = nil
    if itemData.unusable then return end

    if scanData.itemKey then
        scanData.name, scanData.level, scanData.itemIcon = itemData.name, itemData.itemLevel, itemData.itemIcon
    end

    scanData.totalWeight = itemData.totalWeight
    scanData.weightPerCopper = itemData.totalWeight / scanData.lowestPrice
    scanData.itemEquipLoc = itemData.itemEquipLoc
    scanData.ratio = 10.0 -- Empty slot value
    scanData.comparisons = addon.itemUpgrades:CompareItemWeight(itemLink) or {}

    local budgetCost = math.max(1, scanData.lowestPrice - (itemData.sellPrice or 0))
    local ratio, rwpc, weightIncrease
    local highestRWPC, highestRatio, highestWeightIncrease = -1, 0, 0
    -- TODO account for multi-slot comparisons, show both
    for _, compareData in ipairs(scanData.comparisons) do
        -- To avoid complicated comparison, use ratio as a multiplier
        ratio = compareData.Ratio
        weightIncrease = compareData.WeightIncrease
        if ratio then
            rwpc = (scanData.totalWeight * ratio) / budgetCost
        else -- Treat an empty slot as 1:1 upgrade weight
            weightIncrease = IsWeaponSlot(itemData.itemEquipLoc) and compareData.WeightIncrease or scanData.totalWeight
            ratio = weightIncrease
            rwpc = weightIncrease / budgetCost
        end

        if rwpc > highestRWPC then highestRWPC = rwpc end

        if ratio > highestRatio then
            highestRatio = ratio
            highestWeightIncrease = weightIncrease
        end
    end

    scanData.ratio = highestRatio
    scanData.relativeWeightPerCopper = highestRWPC
    scanData.weightIncrease = highestWeightIncrease
end

local function analyzeSlotUpgrade(scanData, itemLink, bAS)
    -- Empty slot, so the rest of this won't handle itself
    if not bAS then return end

    if scanData.ratio and scanData.ratio > bAS.best.ratio then
        bAS.best.ratio = scanData.ratio
        bAS.best.itemLink = itemLink
        bAS.best.itemID = scanData.itemID
        bAS.best.itemKey = scanData.itemKey
        bAS.best.itemIcon = scanData.itemIcon
        bAS.best.name = scanData.name
        bAS.best.level = scanData.level
        bAS.best.weightIncrease = scanData.weightIncrease
        bAS.best.totalWeight = scanData.totalWeight

        bAS.best.lowestPrice = ahSession.scanData[itemLink].lowestPrice
    end

    -- Done processing, is empty slot
    if not scanData.relativeWeightPerCopper then return true end

    if scanData.relativeWeightPerCopper > bAS.budget.rwpc then
        bAS.budget.ratio = scanData.ratio
        bAS.budget.rwpc = scanData.relativeWeightPerCopper
        bAS.budget.itemLink = itemLink
        bAS.budget.itemID = scanData.itemID
        bAS.budget.itemKey = scanData.itemKey
        bAS.budget.itemIcon = scanData.itemIcon
        bAS.budget.name = scanData.name
        bAS.budget.level = scanData.level
        bAS.budget.weightIncrease = scanData.weightIncrease
        bAS.budget.totalWeight = scanData.totalWeight

        bAS.budget.lowestPrice = ahSession.scanData[itemLink].lowestPrice
    end

    -- Finished processing, not an empty character slot
    return true
end

-- Because of processing sequencing, override some names for UI
local function getAHSlotName(invEquipType)
    if invEquipType == 'INVTYPE_THROWN' then
        return _G['INVTYPE_RANGED']
    elseif invEquipType == 'INVTYPE_HOLDABLE' then
        return _G['INVTYPE_WEAPONOFFHAND']
    end

    return _G[invEquipType]
end

function addon.itemUpgrades.AH:Analyze()
    ahSession.bestAnalysis = {}

    -- We already know all of this is usable, so just care about slots
    for invEquipType, _ in pairs(session.equippableSlots) do
        ahSession.bestAnalysis[invEquipType] = {
            slotName = getAHSlotName(invEquipType),
            best = {ratio = 0, lowestPrice = 0, itemLink = nil}, -- Biggest upgrade ratio
            budget = {rwpc = 0, lowestPrice = 0, itemLink = nil} -- Biggest upgrade ratio / copper
        }
    end

    local bAS

    for itemLink, scanData in pairs(ahSession.scanData) do
        calculate(itemLink, scanData)

        bAS = ahSession.bestAnalysis[scanData.itemEquipLoc]
        -- print("Analyze", itemLink, "weightPerCopper",
        --      scanData.weightPerCopper, "relativeWPC",
        --      scanData.relativeWeightPerCopper, "ratio", scanData.ratio)
        analyzeSlotUpgrade(scanData, itemLink, bAS)
    end

    if not RXPCData then return end

    local cache = {
        version = AHCacheVersion,
        createdAt = self.forever and RXPCData.itemUpgradeAHScan and RXPCData.itemUpgradeAHScan.createdAt or time(),
        class = addon.player.class,
        level = UnitLevel("player"),
        spec = addon.settings.profile.itemUpgradeSpec or false,
        gear = {},
        results = {}
    }

    local slotId
    for _, slotData in pairs(session.equippableSlots) do
        if type(slotData) == "table" then
            for _, nestedSlotId in pairs(slotData) do
                cache.gear[nestedSlotId] = addon.GetEquippedItemLink(nestedSlotId) or false
            end
        else
            slotId = slotData
            cache.gear[slotId] = addon.GetEquippedItemLink(slotId) or false
        end
    end

    local sourceRow, targetRow
    for invEquipType, data in pairs(ahSession.bestAnalysis) do
        if data.best.itemLink or data.budget.itemLink then
            cache.results[invEquipType] = {slotName = data.slotName, best = {}, budget = {}}

            sourceRow = data.best
            if sourceRow.itemLink then
                targetRow = cache.results[invEquipType].best
                targetRow.itemLink = sourceRow.itemLink
                targetRow.itemID = sourceRow.itemID
                targetRow.itemKey = sourceRow.itemKey
                targetRow.itemIcon = sourceRow.itemIcon
                targetRow.name = sourceRow.name
                targetRow.level = sourceRow.level
                targetRow.ratio = sourceRow.ratio
                targetRow.weightIncrease = sourceRow.weightIncrease
                targetRow.lowestPrice = sourceRow.lowestPrice
            end

            sourceRow = data.budget
            if sourceRow.itemLink then
                targetRow = cache.results[invEquipType].budget
                targetRow.itemLink = sourceRow.itemLink
                targetRow.itemID = sourceRow.itemID
                targetRow.itemKey = sourceRow.itemKey
                targetRow.itemIcon = sourceRow.itemIcon
                targetRow.name = sourceRow.name
                targetRow.level = sourceRow.level
                targetRow.ratio = sourceRow.ratio
                targetRow.rwpc = sourceRow.rwpc
                targetRow.weightIncrease = sourceRow.weightIncrease
                targetRow.lowestPrice = sourceRow.lowestPrice
            end
        end
    end

    RXPCData.itemUpgradeAHCache = cache
end

local function setKindIcon(frame, image)
    if not frame or not image then
        -- print("setKindIcon: error", frame, image)
        return
    end

    if not frame.KindIcon then frame.KindIcon = frame:CreateTexture(nil, 'OVERLAY') end

    frame.KindIcon:ClearAllPoints()
    if addon.v2 and addon.v2:IsEnabled() then
        frame.KindIcon:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", 4, -4)
        frame.KindIcon:SetSize(20, 20)
    else
        frame.KindIcon:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT")
        frame.KindIcon:SetSize(16, 16)
    end

    frame.KindIcon:SetTexture(image)
    frame.KindIcon:Show()
end

local function getColorizedName(itemLink, itemName)
    if not (itemLink and itemName) then return end

    local quality = addon.GetItemQuality(itemLink)
    if quality then
        local h = ITEM_QUALITY_COLORS[quality].hex

        return h .. itemName .. '|r'
    end

    return itemName
end

local function prettyPrintUpgradeColumn(data, theme)
    local ratio = data.ratio < 0 and _G.EMPTY or prettyPrintRatio(data.ratio)

    return fmt("%s%s|r\n%s+%s EP (BIS)|r", theme.upgradeRatioColor, ratio, theme.upgradeEPColor,
               addon.Round(data.weightIncrease, 2))
end

local function prettyPrintBudgetColumn(data, theme)
    local ratio = data.ratio < 0 and _G.EMPTY or prettyPrintRatio(data.ratio)

    return fmt("%s%s|r\n%s+%s EP|r", theme.upgradeRatioColor, ratio, theme.upgradeEPColor,
               addon.Round(data.weightIncrease, 2))
end

local function onAuctionHouseRowEnter(row)
    if ahSession.selectedRow == row then return end

    row:LockHighlight()
end

local function onAuctionHouseRowLeave(row)
    if ahSession.selectedRow == row then return end

    row:UnlockHighlight()
end

local function onAuctionHouseRowClick(this)
    -- print("row:OnClick", this.nodeData.ItemID, this.nodeData.Name, this.nodeData.BuyoutMoney)

    if ahSession.selectedRow == this then
        ahSession.selectedRow = nil
        this:UnlockHighlight()

        ahSession.displayFrame.buyButton:Disable()
    else
        -- Remove previous locked highlight
        if ahSession.selectedRow then ahSession.selectedRow:UnlockHighlight() end

        ahSession.selectedRow = this

        this:LockHighlight()

        if this.nodeData.BuyoutMoney <= GetMoney() then
            ahSession.displayFrame.buyButton:Enable()
        else
            ahSession.displayFrame.buyButton:Disable()
        end
    end
end

local auctionHouseRowHandlers = {
    OnEnter = function(row, anchor)
        if anchor == row.ItemIcon and row.ItemID then
            GameTooltip:SetOwner(anchor)
            GameTooltip:SetHyperlink(row.ItemLink)
            GameTooltip:Show()
        end

        onAuctionHouseRowEnter(row)
    end,

    OnLeave = function(row, anchor)
        onAuctionHouseRowLeave(row)

        if anchor == row.ItemIcon then
            GameTooltip_Hide()
            ResetCursor()
        end
    end,

    OnClick = onAuctionHouseRowClick
}

local function initializeAuctionHouseRow(row, data)
    if not data then
        row:Hide()

        return
    end

    row.nodeData = data
    row.ItemLink = data.ItemLink
    row.ItemID = data.ItemID
    row.Name:SetText(data.ColorizedName)
    row.ItemLevel.Text:SetText(data.ItemLevel)
    row.UpdateEP.Text:SetText(data.UpdateEPText)
    row.ItemIcon.IconTexture:SetTexture(data.ItemIcon)

    setKindIcon(row.ItemIcon, data.ItemKindIcon)

    row.Buyout.Money.staticMoney = data.BuyoutMoney
    MoneyFrame_Update(row.Buyout.Money, data.BuyoutMoney)

    row:Show()
end

local function initializeAuctionHouseBlock(itemBlock, data)
    itemBlock:SetRowHandlers(auctionHouseRowHandlers)

    local frame = itemBlock.frame
    frame.Header.Name:SetText(data.Name)

    initializeAuctionHouseRow(frame.Best, data.best)
    initializeAuctionHouseRow(frame.Budget, data.budget)
end

local function getAuctionHouseRowData(data, itemKindIcon, updateEPText, theme)
    return {
        ItemLink = data.itemLink,
        ItemID = data.itemID,
        ItemKey = data.itemKey,
        ItemKindIcon = itemKindIcon,
        Name = data.name,
        ColorizedName = getColorizedName(data.itemLink, data.name),
        ItemLevel = data.level,
        UpdateEPText = updateEPText(data, theme),
        TotalWeight = data.totalWeight,
        BuyoutMoney = data.lowestPrice,
        ItemIcon = data.itemIcon
    }
end

local function getAuctionHouseBlockData(data, theme, upgradeIcon, valueIcon)
    local blockData = {Name = data.slotName}

    if data.best.itemLink then
        blockData.best = getAuctionHouseRowData(data.best, upgradeIcon, prettyPrintUpgradeColumn, theme)
    end

    if data.budget.itemLink and data.budget.itemLink ~= data.best.itemLink then
        blockData.budget = getAuctionHouseRowData(data.budget, valueIcon, prettyPrintBudgetColumn, theme)
    end

    return blockData
end

function addon.itemUpgrades.AH:CreateEmbeddedGui()
    if ahSession.displayFrame or not addon.ui.v2 then return end

    local attachment = _G.AuctionFrame
    if self.forever then attachment = _G.AuctionHouseFrame end
    if not attachment then return end

    ahSession.displayFrame = addon.ui.v2:CreateAuctionHouse().frame

    ahSession.displayFrame:SetParent(attachment)
    ahSession.displayFrame:SetPoint("TOPLEFT", attachment, "TOPLEFT")
    ahSession.displayFrame:SetPoint("BOTTOMRIGHT", attachment, "BOTTOMRIGHT")

    ahSession.scanStatus.baseTitle = fmt("%s - %s", addon.title, _G.MINIMAP_TRACKING_AUCTIONEER)
    ahSession.displayFrame.Title:SetText(ahSession.scanStatus.baseTitle)

    ahSession.displayFrame.searchButton:SetScript("OnClick", function()
        if ahSession.isScanning then
            ahSession.cancelRequested = true
            setAHScanButton(_G.CANCEL, false)

            return
        end

        resetAHScanResults(self.forever ~= nil)
        ahSession.displayFrame.Results:ReleaseChildren()
        ahSession.displayFrame.Results:SetScroll(0)
        resetAHScanProgress()

        ahSession.scanCancelled = false
        ahSession.isScanning = true
        if C_AuctionHouse and attachment == _G.AuctionHouseFrame then
            attachment:SetTitle(ahSession.scanStatus.baseTitle)
            ahSession.displayFrame.SearchStatus:SetText(_G.SEARCHING)
            ahSession.displayFrame.SearchStatus:Show()
        else
            ahSession.displayFrame.Title:SetText(ahSession.scanStatus.baseTitle)
        end

        setAHScanButton(_G.CANCEL, true)

        addon.itemUpgrades.AH:Scan(0)
    end)

    ahSession.displayFrame.buyButton:SetScript("OnClick", function(this)
        this:Disable()
        addon.itemUpgrades.AH:SearchForBuyoutItem(ahSession.selectedRow and ahSession.selectedRow.nodeData)
    end)
    ahSession.displayFrame.buyButton:Disable()

    if self.forever then return self.forever.CreateTab(self, attachment) end

    local index = attachment.numTabs + 1
    local tabButton = CreateFrame("Button", "AuctionFrameTab" .. index, attachment, "AuctionTabTemplate")

    tabButton.isRXP = true
    tabButton:SetText(addon.name)
    tabButton:SetID(index)

    tabButton:SetPoint("TOPLEFT", "AuctionFrameTab" .. (index - 1), "TOPRIGHT", -8, 0)

    tabButton:HookScript("OnHide", function() ahSession.displayFrame:Hide() end)

    tabButton.Selected = function(this)
        PanelTemplates_SetTab(attachment, this)

        _G.AuctionFrameTopLeft:SetTexture("Interface\\AuctionFrame\\UI-AuctionFrame-Bid-TopLeft")
        _G.AuctionFrameTop:SetTexture("Interface\\AuctionFrame\\UI-AuctionFrame-Auction-Top")
        _G.AuctionFrameTopRight:SetTexture("Interface\\AuctionFrame\\UI-AuctionFrame-Auction-TopRight")
        _G.AuctionFrameBotLeft:SetTexture("Interface\\AuctionFrame\\UI-AuctionFrame-Bid-BotLeft")
        _G.AuctionFrameBot:SetTexture("Interface\\AuctionFrame\\UI-AuctionFrame-Auction-Bot")
        _G.AuctionFrameBotRight:SetTexture("Interface\\AuctionFrame\\UI-AuctionFrame-Bid-BotRight")

        ahSession.displayFrame:Show()

        if next(ahSession.scanData) then addon.itemUpgrades.AH:Analyze() end

        addon.itemUpgrades.AH:DisplayEmbeddedResults()

        _G.AuctionFrame.type = "list"
        _G.SetAuctionsTabShowing(false)

        PanelTemplates_SelectTab(this)
    end

    tabButton.Deselected = function(this)
        PanelTemplates_DeselectTab(this)

        ahSession.displayFrame:Hide()
    end

    hooksecurefunc(_G, "AuctionFrameTab_OnClick", function(button)
        ahSession.buyoutSearch = nil
        if not button.isRXP then
            tabButton:Deselected()

            return
        end

        tabButton:Selected()
    end)

    PanelTemplates_TabResize(tabButton, 0, nil, 36)
    PanelTemplates_SetNumTabs(attachment, index)
    PanelTemplates_EnableTab(attachment, index)

end

StaticPopupDialogs["RXPNoUpgradesFound"] = {
    text = L("No item upgrades found"),
    button1 = _G.OKAY,
    timeout = 0,
    whileDead = 1,
    hideOnEscape = 1,
    showAlert = 1
}

function addon.itemUpgrades.AH:DisplayEmbeddedResults(showEmptyResults)
    self:CreateEmbeddedGui()
    if not ahSession.displayFrame or not ahSession.displayFrame:IsVisible() then return end

    if not ahSession.bestAnalysis then
        local cache = getAHCache()
        if cache then ahSession.bestAnalysis = cache.results end
    end

    if ahSession.scanCancelled then
        ahSession.displayFrame.Title:SetText(getAHCancelledTitle(next(ahSession.scanData) ~= nil))
    end

    if not ahSession.bestAnalysis then return end

    local results = ahSession.displayFrame.Results

    clearAHSelection()
    results:ReleaseChildren()
    results:SetScroll(0)
    results:PauseLayout()

    local theme = addon.v2:GetAuctionHouseTheme()
    local useV2Icons = addon.v2 and addon.v2:IsEnabled()
    local upgradeIcon = useV2Icons and theme.upgradeIcon or theme.legacyUpgradeIcon
    local valueIcon = useV2Icons and theme.valueIcon or theme.legacyValueIcon
    local orderedResults, weaponCount = {}, 0
    for equipSlot, data in pairs(ahSession.bestAnalysis) do
        if data.best.itemLink or data.budget.itemLink then
            if IsWeaponSlot(equipSlot) then
                weaponCount = weaponCount + 1
                tinsert(orderedResults, weaponCount, data)
            else
                tinsert(orderedResults, data)
            end
        end
    end

    local blockData, itemBlock
    for _, data in ipairs(orderedResults) do
        blockData = getAuctionHouseBlockData(data, theme, upgradeIcon, valueIcon)
        itemBlock = AceGUI:Create("RXPV2AuctionHouseItemBlock")
        itemBlock:SetFullWidth(true)
        itemBlock:SetResultCount(blockData.best and blockData.budget and 2 or 1)

        initializeAuctionHouseBlock(itemBlock, blockData)
        results:AddChild(itemBlock)
    end

    results:ResumeLayout()
    results:DoLayout()

    if showEmptyResults and #orderedResults == 0 then _G.StaticPopup_Show("RXPNoUpgradesFound") end
end

if addon.game ~= "FOREVER" or not C_AuctionHouse then return end

addon.itemUpgrades.AH.forever = {}

local GetNumReplicateItems = C_AuctionHouse.GetNumReplicateItems
local GetReplicateItemInfo = C_AuctionHouse.GetReplicateItemInfo
local GetReplicateItemLink = C_AuctionHouse.GetReplicateItemLink
local MakeItemKey = C_AuctionHouse.MakeItemKey
local ReplicateItems = C_AuctionHouse.ReplicateItems

local replicateCooldown = 15 * 60
local replicateTimeout, searchCooldownTimer

function addon.itemUpgrades.AH.forever.UpdateSearchButton()
    if ahSession.isScanning then return end

    if searchCooldownTimer then
        searchCooldownTimer:Cancel()
        searchCooldownTimer = nil
    end

    local lastScan = RXPData.itemUpgradeAHReplicateAt
    local remaining = lastScan and lastScan + replicateCooldown - time() or 0
    setAHScanButton(_G.SEARCH, remaining <= 0)
    if remaining > 0 then
        searchCooldownTimer = C_Timer.NewTimer(remaining, addon.itemUpgrades.AH.forever.UpdateSearchButton)
    end
end

local function processReplicateResults()
    local scanGeneration = ahSession.scanGeneration
    local total = GetNumReplicateItems()
    local minLevel, maxLevel = math.max(1, addon.player.level - 5), addon.player.level
    local listingGroups = {}
    local processed = 0

    local function processBatch()
        if scanGeneration ~= ahSession.scanGeneration or not ahSession.isScanning then return end

        if ahSession.cancelRequested then
            finishAHScan(true)

            return
        end

        local quality, usable, buyout, itemID, itemLink, equipSlot, classID, subclassID
        local itemData, itemLevel, requiredLevel, suffix, groupKey, group
        local batchEnd = math.min(processed + 1000, total)
        for index = processed, batchEnd - 1 do
            _, _, _, quality, usable, _, _, _, _, buyout, _, _, _, _, _, _, itemID = GetReplicateItemInfo(index)

            if usable ~= false and quality and quality >= Enum.ItemQuality.Uncommon and
                buyout and buyout > 0 and itemID and itemID > 0 then
                equipSlot, classID, subclassID = addon.GetItemEquipInfo(itemID)

                if (classID == Enum.ItemClass.Armor or classID == Enum.ItemClass.Weapon) and
                    session.equippableSlots[equipSlot] and IsUsableByPlayer(subclassID, equipSlot) then

                    itemLink = GetReplicateItemLink(index)
                    itemData = addon.GetItemData(itemLink)
                    requiredLevel = itemData and itemData.itemMinLevel

                    if requiredLevel and requiredLevel >= minLevel and requiredLevel <= maxLevel then
                        itemLevel = itemData.itemLevel

                        suffix = tonumber(itemLink:match("item:%d+:[^:]*:[^:]*:[^:]*:[^:]*:[^:]*:([%-]?%d+)")) or 0
                        groupKey = fmt("%d:%d:%d", itemID, itemLevel, suffix)
                        group = listingGroups[groupKey]

                        if not group then
                            group = {itemKey = MakeItemKey(itemID, itemLevel, suffix)}
                            listingGroups[groupKey] = group
                        end

                        tinsert(group, {itemLink = itemLink, lowestPrice = buyout})
                    end
                end
            end
        end

        processed = batchEnd

        if processed < total then
            ahSession.displayFrame.SearchStatus:SetText(fmt("%s %s / %s (%d/%d)", _G.SEARCHING,
                                                           _G.AUCTION_CATEGORY_ARMOR, _G.AUCTION_CATEGORY_WEAPONS,
                                                           processed, total))
            C_Timer.After(0, processBatch)

            return
        end

        local listing
        for _, listings in pairs(listingGroups) do
            table.sort(listings, function(first, second) return first.lowestPrice < second.lowestPrice end)

            for listingIndex = 1, math.min(5, #listings) do
                listing = listings[listingIndex]

                if not ahSession.scanData[listing.itemLink] then
                    listing.itemID = listings.itemKey.itemID
                    listing.itemKey = listings.itemKey
                    ahSession.scanData[listing.itemLink] = listing
                end
            end
        end

        RXPCData.itemUpgradeAHScan = {
            createdAt = RXPData.itemUpgradeAHReplicateAt or time(),
            level = maxLevel,
            listings = CopyTable(ahSession.scanData)
        }

        finishAHScan(false)
    end

    processBatch()
end

function addon.itemUpgrades.AH.forever:Setup()
    addon.itemUpgrades.AH:RegisterEvent("REPLICATE_ITEM_LIST_UPDATE", function()
        if ahSession.isScanning and not replicateTimeout then return end

        local now = time()
        if GetNumReplicateItems() > 0 and (not RXPData.itemUpgradeAHReplicateAt or
            now - RXPData.itemUpgradeAHReplicateAt >= replicateCooldown) then
            RXPData.itemUpgradeAHReplicateAt = now
            if ahSession.displayFrame then self.UpdateSearchButton() end
        end
        if not ahSession.sentQuery or not replicateTimeout then return end

        replicateTimeout:Cancel()
        replicateTimeout = nil
        processReplicateResults()
    end)
end

function addon.itemUpgrades.AH.forever.Scan(retries, maxRetries, scanGeneration)
    if replicateTimeout then
        replicateTimeout:Cancel()
        replicateTimeout = nil
    end

    if RXPData.itemUpgradeAHReplicateAt then
        local snapshotAge = time() - RXPData.itemUpgradeAHReplicateAt
        if snapshotAge < AHCacheTTL and GetNumReplicateItems() > 0 then
            ahSession.sentQuery = true
            processReplicateResults()
            return
        elseif snapshotAge < replicateCooldown then
            finishAHScan(false, L("Full auction scan unavailable"))
            return
        end
    end

    if not C_AuctionHouse.IsThrottledMessageSystemReady() then
        if retries < 10 then
            C_Timer.After(1, function() addon.itemUpgrades.AH:Scan(retries + 1, maxRetries, scanGeneration) end)
        else
            finishAHScan(false, L("Full auction scan unavailable"))
        end
        return
    end

    ahSession.sentQuery = true
    replicateTimeout = C_Timer.NewTimer(45, function()
        replicateTimeout = nil
        if not ahSession.isScanning or scanGeneration ~= ahSession.scanGeneration then return end
        if ahSession.cancelRequested then
            finishAHScan(true)
        else
            finishAHScan(false, L("Full auction scan unavailable"))
        end
    end)
    ReplicateItems()
end

function addon.itemUpgrades.AH.forever.SearchForBuyoutItem(itemData)
    if not _G.AuctionHouseFrame:IsShown() then return end

    if not C_AuctionHouse.IsThrottledMessageSystemReady() then
        ahSession.displayFrame.buyButton:Enable()
        return
    end

    _G.AuctionHouseFrame:SetDisplayMode(_G.AuctionHouseFrameDisplayMode.Buy)
    _G.AuctionHouseFrame:GetCategoriesList():SetSelectedCategory(nil)
    _G.AuctionHouseFrame:SetSearchText(itemData.Name)
    _G.AuctionHouseFrame.SearchBar:StartSearch()
end

function addon.itemUpgrades.AH.forever.CreateTab(ah, attachment)
    ah.forever.UpdateSearchButton()
    local searchButton = ahSession.displayFrame.searchButton
    searchButton:SetMotionScriptsWhileDisabled(true)
    searchButton:HookScript("OnEnter", function(this)
        if this:IsEnabled() or ahSession.isScanning or not RXPData.itemUpgradeAHReplicateAt then return end

        local remaining = RXPData.itemUpgradeAHReplicateAt + replicateCooldown - time()
        if remaining <= 0 then return end

        GameTooltip:SetOwner(this, "ANCHOR_TOP")
        GameTooltip:SetText(fmt(L("Full scan on cooldown (%s remaining)"),
                                fmt("%d:%02d", math.floor(remaining / 60), remaining % 60)))
        GameTooltip:Show()
    end)
    searchButton:HookScript("OnLeave", function(this)
        if GameTooltip:IsOwned(this) then GameTooltip:Hide() end
    end)

    ahSession.displayFrame:HookScript("OnShow", function()
        ah.forever.UpdateSearchButton()

        local cache = getAHCache()
        if cache then
            ahSession.bestAnalysis = cache.results
        elseif not next(ahSession.scanData) then
            local scan = RXPCData.itemUpgradeAHScan
            if scan and scan.level == addon.player.level and time() - scan.createdAt < AHCacheTTL then
                ahSession.scanData = CopyTable(scan.listings)
            end
        end

        if not cache and next(ahSession.scanData) then ah:Analyze() end
        ah:DisplayEmbeddedResults()
    end)
    ahSession.displayFrame:HookScript("OnHide", function()
        if ahSession.isScanning then finishAHScan(true) end
    end)

    local tabLibrary = LibStub("LibAHTab-1-0", true)
    if tabLibrary then
        tabLibrary:CreateTab(addon.name, ahSession.displayFrame, addon.name, ahSession.scanStatus.baseTitle)
    else
        local previousTab = attachment.Tabs[#attachment.Tabs]

        local tabButton = CreateFrame("Button", nil, attachment, "AuctionHouseFrameDisplayModeTabTemplate")
        tabButton:SetText(addon.name)
        PanelTemplates_TabResize(tabButton, 20, nil, 70)
        tabButton:SetPoint("TOPLEFT", previousTab, "TOPRIGHT", 3, 0)
        PanelTemplates_DeselectTab(tabButton)

        tabButton:SetScript("OnClick", function(this)
            attachment:SetDisplayMode({})
            attachment.displayMode = nil
            for _, tab in ipairs(attachment.Tabs) do PanelTemplates_DeselectTab(tab) end
            PanelTemplates_SelectTab(this)
            attachment:SetTitle(ahSession.scanStatus.baseTitle)
            ahSession.displayFrame:Show()
        end)

        hooksecurefunc(attachment, "SetDisplayMode", function(_, mode)
            if mode and #mode > 0 then
                PanelTemplates_DeselectTab(tabButton)
                ahSession.displayFrame:Hide()
            end
        end)
    end
end
