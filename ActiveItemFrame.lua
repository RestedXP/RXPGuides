local _, addon = ...

local _G = _G
local L = addon.locale.Get

local AceGUI = LibStub("AceGUI-3.0")
local GameTooltip = _G.GameTooltip
local GetSpellInfo = C_Spell and C_Spell.GetSpellInfo and addon.GetSpellInfo or _G.GetSpellInfo
-- local GetSpellTexture = C_Spell and C_Spell.GetSpellTexture or _G.GetSpellTexture
-- local GetSpellSubtext = C_Spell and C_Spell.GetSpellSubtext or _G.GetSpellSubtext
-- local IsCurrentSpell = C_Spell and C_Spell.IsCurrentSpell or _G.IsCurrentSpell
-- local IsSpellKnown = C_Spell and C_Spell.IsSpellKnown or _G.IsSpellKnown
-- local IsPlayerSpell = C_Spell and C_Spell.IsPlayerSpell or _G.IsPlayerSpell

-- start, duration, enabled, modRate = GetSpellCooldown(spell)
local GetSpellCooldown = addon.GetSpellCooldown

local function GetActiveItemList(ref)
    local itemList = {}
    local activeItems = {}
    local activeSpells = {}
    local activeMacros = {}
    --[[
    if not (ref and ref.activeItems) then
        ref = addon
    end]]
    ref = addon

    if ref.activeSpells then
        for spellId,arg in pairs(ref.activeSpells) do
            --print(arg)
            if (addon.IsPlayerSpell(spellId) or arg == "p") and not activeSpells[spellId] then
                local name, rank, icon = GetSpellInfo(spellId)
                activeSpells[spellId] = true
                table.insert(itemList, {
                    name = name,
                    texture = icon,
                    spell = true,
                    id = spellId,
                    arg = arg,
                })
            end
        end
    end

    if ref.activeMacros then
        for id,arg in pairs(ref.activeMacros) do
            --print(arg)
            if not activeMacros[id] then
                local icon,name = id:match("(%d+):(.*)")
                icon = tonumber(icon)
                if not icon or icon == 0 then
                    icon = 134400
                end
                activeMacros[id] = true

                if name then
                    table.insert(itemList, {
                        name = name,
                        texture = icon,
                        macro = true,
                        arg = arg,
                    })
                end
            end
        end
    end

    addon.ForEachInventoryItem(function(id, invSlot, bag, slot)
        local arg = ref.activeItems[id]
        if not arg or (bag and activeItems[id]) then return end
        if bag then activeItems[id] = true end

        local itemData = addon.GetItemData(id)
        table.insert(itemList, {
            name = itemData and itemData.name,
            texture = itemData and itemData.itemIcon,
            invSlot = invSlot,
            bag = bag,
            slot = slot,
            id = id,
            spell = false,
            arg = arg,
        })
    end, true, false)

    local itemData
    for id,arg in pairs(ref.activeItems) do
        local toy = C_ToyBox and PlayerHasToy(id)
        if not activeItems[id] and (arg == "p" or toy) then
            activeItems[id] = true
            local name,icon
            if toy then
             _, name, icon = C_ToyBox.GetToyInfo(id)
            else
                itemData = addon.GetItemData(id)
                name = itemData and itemData.name
                icon = itemData and itemData.itemIcon
            end
            table.insert(itemList, {
                name = name,
                texture = icon,
                toy = toy,
                id = id,
                spell = false,
                arg = arg,
            })
        end
    end

    if addon.itemUpgrades and addon.itemUpgrades.recommendedItems then
        for _, item in ipairs(addon.itemUpgrades.recommendedItems) do
            if not ref.activeItems[item.id] and
                not (RXPCData.dismissedUpgrades and RXPCData.dismissedUpgrades[item.guid]) then
                table.insert(itemList, item)
            end
        end
    end

    return itemList
end

local function UpdateCooldowns()
    if not (addon.activeItemWindow and addon.activeItemWindow:IsShown()) then
        return
    end
    --[[local function FormatCooldown(startTime, remaining, enable)

        if remaining < 60 and remaining > 0 then
            return tostring(math.ceil(remaining))
        elseif remaining <= 0 or startTime == 0 then
            return ""
        elseif remaining >= 60 and remaining < 3600 then
            return tostring(math.ceil(remaining / 60 - 0.5)) .. "m"
        elseif remaining >= 3600 then
            return tostring(math.ceil(remaining / 3600 - 0.5)) .. "h"
        end
    end]]
    for i, btn in ipairs(addon.activeItemWindow.buttonList) do
        local id = btn.itemId
        if id and btn:IsShown() then
            local start,duration
            if btn.spell then
                start,duration = GetSpellCooldown(id)
            else
                start,duration = addon.GetItemCooldown(id)
            end
            --local remaining, cd
            if not (addon.IsSecretValue(start) or addon.IsSecretValue(duration)) and start and duration then
                --remaining = start + duration - GetTime()
                --cd = FormatCooldown(start,remaining,enable)
                btn.cooldown:SetCooldown(start,duration)
            else
                btn.cooldown:Clear()
            end
            -- print(cd)
            --[[if cd ~= btn.cd then
                btn.cd = cd
                btn.text:SetText(cd)
            end]]
        else
            btn.cooldown:Clear()
        end
    end
end

function addon:CreateActiveItemFrame()
    if self.activeItemWindow then return end

    local window = AceGUI:Create("RXPV2MiniFrame")
    window.hideBackgroundSetting = "activeItemHideBG"
    window:SetAutoAdjustHeight(false)
    window.frame.saveSize = false
    self.activeItemWindow = window

    _G.RXPItemFrame = window.frame
    addon.enabledFrames["activeItemFrame"] = window.frame
    window.frame.IsFeatureEnabled = function()
        local shown = not addon.settings.profile.disableItemWindow and next(GetActiveItemList()) ~= nil
        return shown,true
    end

    window.buttonList = {}
    window:SetPoint("CENTER", UIParent, "CENTER", 0, 0)

    window.frame:RegisterEvent("SPELL_UPDATE_COOLDOWN")
    window.frame:RegisterEvent("PLAYER_REGEN_ENABLED")
    window.frame:SetScript("OnEvent",UpdateCooldowns)

    window:SetScale(addon.settings.profile.activeItemsScale)
    window:UpdateTheme()
    window:SetTitle(L("Active Items"))

    window:SetContextMenu(function()
        local optionsMenu = {}

        if addon.itemUpgrades then
            table.insert(optionsMenu, {
                text = L("Enable Active Item Upgrades"),
                isNotRadio = true,
                disabled = not addon.settings.profile.enableTips or addon.player.level == addon.player.maxlevel,
                checked = function() return addon.settings.profile.enableActiveItemUpgrades end,
                func = function()
                    local enabled = not addon.settings.profile.enableActiveItemUpgrades

                    addon.comms:ShowConfirmation(L("Enable Active Item Upgrades"),
                        L("This requires a reload to take effect, continue?"), L("Reload"), function()
                            addon.settings.profile.enableActiveItemUpgrades = enabled

                            _G.ReloadUI()
                        end)
                end
            })
        end

        table.insert(optionsMenu, {
            text = L("Hide Background"),
            isNotRadio = true,
            keepShownOnClick = true,
            checked = function() return addon.settings.profile.activeItemHideBG end,
            func = function()
                addon.settings.profile.activeItemHideBG = not addon.settings.profile.activeItemHideBG

                window:UpdateTheme()
            end
        })

        return optionsMenu
    end)

    window:SetHeight(43)
    window:Hide()
end

local fOnEnter = function(self)
    -- print(self.itemId)
    if not GameTooltip:IsForbidden() and (self.itemId or self.macro) then
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        if self.upgrade then
            GameTooltip:SetHyperlink(self.upgrade.itemLink)

            if not addon.settings.profile.disableUpgradeTooltip and not InCombatLockdown() then
                GameTooltip:AddLine("  " .. L("Left-click to equip. Right-click to dismiss."))
            end
        elseif self.bag or self.invSlot then
            GameTooltip:SetInventoryItemByID(self.itemId)
        elseif self.spell then
            GameTooltip:SetSpellByID(self.itemId)
        elseif self.toy then
            GameTooltip:SetToyByItemID(self.itemId)
        elseif self.macro then
            GameTooltip:SetText(self.name)
        else
            GameTooltip:SetItemByID(self.itemId)
        end
        GameTooltip:Show()
    end
end

local fOnLeave = function(self)
    if not GameTooltip:IsForbidden() then GameTooltip:Hide() end
    if self.upgrade then return end

    if IsMouseButtonDown() and not InCombatLockdown() and (not IsMouseButtonDown("Left") or IsModifierKeyDown()) and not SpellIsTargeting() then
        if self.bag and self.slot then
            addon.PickupContainerItem(self.bag, self.slot)
        end
    end
end

local fPostClick = function(self, button, isDown)
    local item = self.upgrade
    if not item or isDown or InCombatLockdown() then return end

    if not addon.DoesItemExist(item.bag, item.slot) then return end
    if addon.GetItemGUID(item.bag, item.slot) ~= item.guid then return end

    if button == "RightButton" then
        fOnLeave(self)

        RXPCData.dismissedUpgrades = RXPCData.dismissedUpgrades or {}
        RXPCData.dismissedUpgrades[item.guid] = true

        addon.UpdateItemFrame()

        return
    end

    if button ~= "LeftButton" or GetCursorInfo() then return end

    addon.PickupContainerItem(item.bag, item.slot)

    EquipCursorItem(item.equipSlot)

    -- Prevent BoE from blocking prompt
    local cursorLink = select(3, GetCursorInfo())
    if cursorLink and cursorLink ~= item.itemLink then ClearCursor() end
end

function addon.UpdateItemFrame()
    if not addon.activeItemWindow then return end

    if InCombatLockdown() then return end

    if addon.player.houseGUID then
        if not RXPTELEPORTTO then
            local a = CreateFrame("Button", "RXPTELEPORTTO", nil, "SecureActionButtonTemplate")
            a:SetSize(1,1)
            a:SetAttribute("useOnKeyDown", false)
            a:SetScript("PostClick", nil)
            a:RegisterForClicks("AnyDown", "AnyUp")
            a:SetAttribute("type", "teleporthome")
            a:SetAttribute("house-neighborhood-guid", addon.player.neighborhoodGUID)
            a:SetAttribute("house-guid", addon.player.houseGUID)
            a:SetAttribute("house-plot-id", addon.player.plotID)
        end

        if not RXPTELEPORTHOME then
            local a = CreateFrame("Button", "RXPTELEPORTHOME", nil, "SecureActionButtonTemplate")
            a:SetSize(1,1)
            a:SetAttribute("useOnKeyDown", false)
            a:SetScript("PostClick", nil)
            a:RegisterForClicks("AnyDown", "AnyUp")
            a:SetAttribute("type", "returnhome")
        end
    end

    local itemList = GetActiveItemList()

    local i = 0
    for _, item in ipairs(itemList) do
        i = i + 1
        local btn = addon.activeItemWindow.buttonList[i]

        if not btn then
            btn = CreateFrame("Button", "RXPItemFrameButton" .. i, addon.activeItemWindow.frame,
                              "SecureActionButtonTemplate")
            btn:SetAttribute("type1", "item")
            btn:SetSize(25, 25)
            if btn.RegisterForClicks then--and addon.game == "RETAIL" then
                btn:RegisterForClicks("AnyUp","AnyDown")
            end
            addon.activeItemWindow.buttonList[i] = btn

            if i == 1 then
                btn:SetPoint("TOPLEFT", addon.activeItemWindow.frame, "TOPLEFT", 6, -15)
            else
                btn:SetPoint("CENTER", addon.activeItemWindow.buttonList[i - 1], "CENTER", 27, 0)
            end
            btn.icon = btn:CreateTexture(nil, "BACKGROUND");
            local icon = btn.icon
            icon:SetAllPoints(true);
            icon:SetTexture("Interface/Buttons/Button-Backpack-Up");

            --[[btn.text = btn:CreateFontString(nil, "OVERLAY")
            btn.text:ClearAllPoints()
            btn.text:SetPoint("CENTER", btn, 0, 0)
            btn.text:SetJustifyH("CENTER")
            btn.text:SetJustifyV("MIDDLE")
            btn.text:SetTextColor(1, 1, 1)
            btn.text:SetFont(addon.font, 15, "OUTLINE")
            btn.text:SetText("")]]

            btn.cooldown = CreateFrame("Cooldown", "$parentCooldown", btn, "CooldownFrameTemplate")
            btn.cooldown:SetAllPoints();
            btn.cooldown:Hide()

            btn:SetScript("OnEnter", fOnEnter)
            btn:SetScript("OnLeave", fOnLeave)
            btn:SetScript("PostClick", fPostClick)

            local ht = btn:CreateTexture(nil, "HIGHLIGHT")
            ht:SetAllPoints(true)
            ht:SetTexture("Interface\\Buttons\\ButtonHilight-Square")
            ht:SetBlendMode("ADD")
        end

        -- print(id,item.texture,item.name)
        local attribute = "item"
        if item.equipSlot then
            attribute = nil
        elseif item.macro then
            attribute = "macro"
        elseif item.spell then
            attribute = "spell"
        end
        btn:SetAttribute("type1",attribute)
        if attribute == "item" then
            --btn:SetAttribute("macro", format("/use item:%d",item.id))
            btn:SetAttribute(attribute, format("item:%d",item.id))
        elseif attribute == "macro" then
            btn:SetAttribute("macrotext", item.arg)
        elseif attribute == "spell" then
            btn:SetAttribute(attribute, item.name)
        end

        if btn.itemId ~= item.id and btn.cooldown then
            btn.cooldown:Clear()
        end
        btn.itemId = item.id
        btn.upgrade = item.equipSlot and item
        btn.bag = item.bag
        btn.slot = item.slot
        btn.invSlot = item.invSlot
        btn.spell = item.spell
        btn.toy = item.toy
        btn.macro = item.macro
        btn.name = item.name

        btn.icon:SetTexture(item.texture)
        btn:Show()
    end
    -- print("s:",i)
    if i > 0 then addon.activeItemWindow:SetAlpha(1) end

    if i == 0 or addon.settings.profile.disableItemWindow or not addon.settings.profile.showEnabled then
        addon.activeItemWindow:Hide()
    else
        addon.activeItemWindow:Show()
    end

    for n = i + 1, #addon.activeItemWindow.buttonList do addon.activeItemWindow.buttonList[n]:Hide() end
    local width = math.max(addon.activeItemWindow.title:GetWidth() + 10, i * 27 + 8)
    addon.activeItemWindow:SetWidth(width);
    UpdateCooldowns()

end

function addon.ResetItemPosition()
    local f = _G.RXPItemFrame
    f:ClearAllPoints()
    f:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
end
