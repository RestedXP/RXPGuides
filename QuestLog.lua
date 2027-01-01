local addonName, addon = ...
local _G = _G
local fmt, strlower = _G.format, _G.strlower

local AbandonQuest = _G.C_QuestLog and _G.C_QuestLog.AbandonQuest or _G.AbandonQuest
local AddTooltipPostCall = _G.TooltipDataProcessor and _G.TooltipDataProcessor.AddTooltipPostCall
local CanAbandonQuest = _G.C_QuestLog and _G.C_QuestLog.CanAbandonQuest
local GetDifficultyColor = _G.GetDifficultyColor
local GetNumQuests = _G.C_QuestLog and _G.C_QuestLog.GetNumQuestLogEntries or _G.GetNumQuestLogEntries
local GetQuestDifficulty = _G.C_PlayerInfo and _G.C_PlayerInfo.GetContentDifficultyQuestForPlayer
local GetQuestDifficultyColor = _G.GetQuestDifficultyColor
local GetQuestID, GetNumQuestChoices, GetQuestReward = _G.GetQuestID, _G.GetNumQuestChoices, _G.GetQuestReward
local GetQuestItemInfo, GetQuestItemLink = _G.GetQuestItemInfo, _G.GetQuestItemLink
local GetQuestLogChoiceInfo, GetQuestLogItemLink = _G.GetQuestLogChoiceInfo, _G.GetQuestLogItemLink
local GetQuestLogInfo = _G.C_QuestLog and _G.C_QuestLog.GetInfo
local GetSelectedQuest = _G.C_QuestLog and _G.C_QuestLog.GetSelectedQuest
local GetQuestLogSelection, GetNumQuestLogChoices = _G.GetQuestLogSelection, _G.GetNumQuestLogChoices
local IsOnQuest = _G.C_QuestLog and _G.C_QuestLog.IsOnQuest
local ItemTooltipType = _G.Enum and _G.Enum.TooltipDataType and _G.Enum.TooltipDataType.Item
local QuestLogSetSelection = _G.QuestLog_SetSelection
local SelectQuestLogEntry = _G.SelectQuestLogEntry
local SetAbandonQuest = _G.C_QuestLog and _G.C_QuestLog.SetAbandonQuest or _G.SetAbandonQuest
local SetSelectedQuest = _G.C_QuestLog and _G.C_QuestLog.SetSelectedQuest

local GetQuestLogTitle
if GetQuestLogInfo then
    GetQuestLogTitle = function(index)
        local questInfo = GetQuestLogInfo(index)
        if not questInfo then return end

        local questID = questInfo.questID
        return questInfo.title, questInfo.level, questInfo.suggestedGroup, questInfo.isHeader, questInfo.isCollapsed,
               nil, questInfo.frequency, questID
    end
else
    GetQuestLogTitle = _G.GetQuestLogTitle
end

addon.questLog = {}

local L = addon.locale.Get
local questLogSizes = {CLASSIC = 20, FOREVER = 40}
local maxQuests, lastQuestLogIndex

function addon.questLog:Setup()
    maxQuests = self:GetMaxQuests()
end

function addon.questLog:GetMaxQuests()
    return addon.settings.profile.questLogSize or questLogSizes[addon.game] or 25
end

function addon.questLog:EvaluateChoices(questID, numChoices, isQuestLog)
    local hardCodedReward = addon.GetStepQuestReward(questID)

    if hardCodedReward > 0 then return -1, hardCodedReward, {} end

    -- Calculated choice recommendations are only supported on legacy clients.
    if addon.gameVersion > 40000 then return -1, -1, {} end

    local options = {}
    local itemLink, isUsable, itemData

    for i = 1, numChoices do
        if isQuestLog then
            isUsable = select(5, GetQuestLogChoiceInfo(i, questID))
            itemLink = GetQuestLogItemLink("choice", i)
        else
            isUsable = select(5, GetQuestItemInfo("choice", i))
            itemLink = GetQuestItemLink("choice", i)
        end

        itemData = addon.GetItemData(itemLink) or {}
        itemData.isUsable = isUsable

        if addon.itemUpgrades and addon.settings:IsEnabled("enableItemUpgrades") then
            itemData.comparisons = addon.itemUpgrades:CompareItemWeight(itemLink) or {}
        else
            itemData.comparisons = {}
        end

        options[i] = itemData
    end

    local bestSellOption, bestSellValue = -1, -1
    local bestRatioOption, bestRatioValue = -1, 0

    for choice, data in ipairs(options) do
        if data.sellPrice and data.sellPrice > bestSellValue then
            bestSellValue = data.sellPrice
            bestSellOption = choice
        end

        for _, compareData in ipairs(data.comparisons) do
            if not compareData.Ratio then
                if compareData.ItemLink == _G.EMPTY then
                    -- An item needs to be 10x better to beat an empty slot fill
                    bestRatioValue = 10.0
                    bestRatioOption = choice
                end
            elseif compareData.Ratio > bestRatioValue then
                bestRatioValue = compareData.Ratio
                bestRatioOption = choice
            end
        end
    end

    return bestSellOption, bestRatioOption, options
end

function addon.questLog:HandleRewards()
    local questID = GetQuestID()
    if not questID or questID <= 0 then return end

    if addon.questTurnIn[questID] == false or addon.disabledQuests[questID] then return end

    local numChoices = GetNumQuestChoices()

    -- Automatically complete quests with no user choice
    if numChoices <= 1 then
        GetQuestReward(1)
        addon:SendEvent("RXP_QUEST_TURNIN", questID, numChoices, 1)

        return
    end

    if addon.IsGamePadEnabled() then return end

    if not addon.questTurnIn[questID] or addon.player.level == addon.player.maxlevel then return end

    -- Keep explicit .turnin rewards ahead of recommendations.
    local hardCodedReward = addon.GetStepQuestReward(questID)
    if hardCodedReward > 0 then
        GetQuestReward(hardCodedReward)
        addon:SendEvent("RXP_QUEST_TURNIN", questID, numChoices, hardCodedReward)

        return
    end

    if not addon.settings.profile.enableItemUpgrades then return end

    if not self.turnInRewards or self.turnInRewards.questID ~= questID then
        local sell, upgrade, options = self:EvaluateChoices(questID, numChoices)

        self.turnInRewards = {questID = questID, sell = sell, upgrade = upgrade, options = options}
    end

    if not addon.settings.profile.enableQuestChoiceRecommendation then return end

    local rewards = self.turnInRewards

    local rewardChoice = rewards.upgrade
    if not (rewardChoice > 0 and rewards.options[rewardChoice] and rewards.options[rewardChoice].isUsable) then
        rewardChoice = addon.settings.profile.enableQuestChoiceGoldRecommendation and rewards.sell
    end

    if rewardChoice and rewardChoice > 0 then
        addon:SendEvent("RXP_QUEST_TURNIN", questID, numChoices, rewardChoice)
    end
end

function addon.questLog:ScanGuide(guide, onQuest, firstStep, lastStep, checkpoint)
    local step, removedQuestID, tag, result, questIDs

    for index = firstStep or 1, math.min(lastStep or #guide.steps, #guide.steps) do
        if checkpoint then checkpoint() end

        step = guide.steps[index]

        if step then
            removedQuestID = tonumber(step.qremove)
            if removedQuestID then
                result = onQuest("abandon", removedQuestID)
                if result ~= nil then return result, index end
            end

            if step.elements then
                for _, element in ipairs(step.elements) do
                    tag = element.tag
                    if tag == "accept" or tag == "acceptmultiple" or tag == "acceptmap" or tag == "daily" or tag ==
                        "turnin" or tag == "turninmultiple" or tag == "dailyturnin" or tag == "complete" or tag ==
                        "abandon" then
                        questIDs = element.ids or {tag == "acceptmap" and element.id or element.questId}
                        for _, questID in ipairs(questIDs) do
                            result = onQuest(tag, questID, element)
                            if result ~= nil then return result, index end
                        end
                    end
                end
            end
        end
    end
end

function addon.questLog:GetGuideLog(questLog, missingAccepts, guide, silent, stopGuide, stopStep)
    if not (questLog and missingAccepts) then
        questLog = {}
        missingAccepts = {}
        guide = guide or addon.currentGuide
    end

    local errorStep, lastQuestAccepted
    local maxQuestLogSize, maxQuestLogStep = 0, 0
    if not (guide and addon.stepLogic.SeasonCheck(guide)) then return end

    local questID, questText, nQuests

    for _, step in ipairs(guide.steps) do
        if not guide.disabledungeons or addon.stepLogic.DungeonCheck(step, guide) then
            questID = tonumber(step.qremove)
            if questID then questLog[questID] = nil end

            for _, element in pairs(step.elements) do
                if element.tag == "accept" or element.tag == "daily" then
                    questID = element.questId or element.ids[1]
                    questID = addon.GetQuestId(questID, guide)
                    lastQuestAccepted = (element.text or tostring(questID)):gsub("^Accept ", "")

                    missingAccepts[questID] = false
                    questLog[questID] = lastQuestAccepted
                elseif element.tag and (element.tag:find("turnin") or element.tag == "abandon") then
                    for _, rawQuestID in pairs(element.ids or {element.questId}) do
                        questID = addon.GetQuestId(rawQuestID, guide)
                        if missingAccepts[questID] == nil and not element.skipIfMissing then
                            questText = questID .. "/" .. (element.text or tostring(questID)) .. "/" .. guide.name
                            missingAccepts[questID] = questText:gsub("^[Tt]urn in", "")
                        end

                        questLog[questID] = nil
                    end
                end
            end

            nQuests = 0
            for _ in pairs(questLog) do nQuests = nQuests + 1 end

            if nQuests > maxQuestLogSize then
                maxQuestLogStep = step.index
                maxQuestLogSize = nQuests
            end

            if (not silent and (nQuests > maxQuests or step.stop)) or
                (stopGuide == guide.key and stopStep == step.index) then
                errorStep = step
                break
            end
        end
    end

    if not silent then
        local numQuests = 0
        print("\n\nGuide: " .. guide.name)

        for logQuestID, logQuestName in pairs(questLog) do
            print(fmt("%s (%d)", logQuestName:gsub("^Accept ", ""), logQuestID))
            numQuests = numQuests + 1
        end

        print("QuestLog length: " .. numQuests)
        print(fmt("QuestLog maximum size: %d - step %d", maxQuestLogSize, maxQuestLogStep))
        maxQuestLogSize = 0
        maxQuestLogStep = 0
    end

    if errorStep and not silent then
        if errorStep.stop then
            print(fmt("Stopped at step %d", errorStep.index or 0))
        else
            print(fmt("Error at step %d: Quest log length greater than %d", errorStep.index or 0, maxQuests))
            print("Last Quest Accepted: ", lastQuestAccepted)
        end
    end

    if not errorStep then
        local nextGroup, nextName = addon.functions.next(false, guide)

        local nextGuide = addon:FetchGuide(nextGroup, nextName)

        if nextGuide and nextGuide.steps then
            nextGuide = addon.ProcessGuideTable(nextGuide)

            if guide.key ~= nextGuide.key then
                return self:GetGuideLog(questLog, missingAccepts, nextGuide, silent, stopGuide, stopStep)
            end
        end
    end

    if not silent then
        local prefix = "\n\nQuests missing an accept step:\n"
        for _, missingAccept in pairs(missingAccepts) do
            if type(missingAccept) == "string" and not missingAccept:find("A Donation of") then
                print(prefix .. missingAccept)
                prefix = ""
            end
        end
    end
    return questLog
end

function addon.GetQuestLog(questLog, missingAccepts, guide, silent, stopGuide, stopStep)
    return addon.questLog:GetGuideLog(questLog, missingAccepts, guide, silent, stopGuide, stopStep)
end

addon.questLog.ui = {
    rewardChoiceIcons = {
        questInfo = {},
        questLog = {},
    },
}

function addon.questLog.ui:Setup()
    self:CreateRewardChoiceIcons()
    self:CreateLogRewardChoiceIcons()

    if QuestLogSetSelection then
        hooksecurefunc("QuestLog_SetSelection", function(index)
            addon.questLog.ui:UpdateButton(index)
            if index and index > 0 then
                addon.questLog.ui:DisplayRewards(select(8, GetQuestLogTitle(index)))
            else
                addon.questLog.ui:HideRewardChoiceIcons()
            end
        end)
    end

    if AddTooltipPostCall and ItemTooltipType then
        AddTooltipPostCall(ItemTooltipType,
                           function(tooltip, tooltipInfo) addon.questLog.ui:SetItemTooltip(tooltip, tooltipInfo) end)
    else
        _G.GameTooltip:HookScript("OnTooltipSetItem",
                                  function(tooltip, tooltipInfo) addon.questLog.ui:SetItemTooltip(tooltip, tooltipInfo) end)
    end
end

function addon.questLog.ui:ShowRewardChoiceIcon(icon, rewardButton, point, offsetY, anchor)
    local overlay = icon.overlay

    if not overlay then
        overlay = _G.CreateFrame("Frame", nil, rewardButton)

        icon.overlay = overlay
    else
        overlay:SetParent(rewardButton)
    end

    overlay:SetFrameLevel(rewardButton:GetFrameLevel() + 1)
    overlay:Show()

    icon:SetParent(overlay)
    icon:ClearAllPoints()
    icon:SetPoint(point, anchor or rewardButton, point, 0, offsetY)

    icon:Show()
end

function addon.questLog.ui:HideRewardChoiceIcons()
    for _, icon in pairs(self.rewardChoiceIcons.questInfo) do
        if icon.overlay then icon.overlay:Hide() end
        if not icon:IsForbidden() then icon:Hide() end
    end

    for _, icon in pairs(self.rewardChoiceIcons.questLog) do
        if icon.overlay then icon.overlay:Hide() end
        if not icon:IsForbidden() then icon:Hide() end
    end
end

function addon.questLog.ui:CreateRewardChoiceIcons()
    if not _G.QuestInfoRewardsFrame then return end

    if not self.rewardChoiceIcons.questInfo.ratio then
        self.rewardChoiceIcons.questInfo.ratio = _G.QuestInfoRewardsFrame:CreateTexture()
        self.rewardChoiceIcons.questInfo.ratio:SetTexture(addon.v2:IsEnabled() and addon.ui.v2:GetTexture("rxp-reward-upgrade") or
                                                    "Interface/AddOns/" .. addonName .. "/Textures/rxp_logo-64")
        self.rewardChoiceIcons.questInfo.ratio:SetSize(20, 20)
        self.rewardChoiceIcons.questInfo.ratio:SetDrawLayer("OVERLAY", 1)
    end

    if self.rewardChoiceIcons.questInfo.ratio.isHooked then return end

    if not self.rewardChoiceIcons.questInfo.value then
        self.rewardChoiceIcons.questInfo.value = _G.QuestInfoRewardsFrame:CreateTexture()
        self.rewardChoiceIcons.questInfo.value:SetTexture(addon.v2:IsEnabled() and addon.ui.v2:GetTexture("rxp-reward-gold") or
                                                    "Interface/GossipFrame/VendorGossipIcon.blp")
        self.rewardChoiceIcons.questInfo.value:SetSize(20, 20)
        self.rewardChoiceIcons.questInfo.value:SetDrawLayer("OVERLAY", 1)
    end

    _G.QuestInfoRewardsFrame:HookScript("OnHide", function()
        self:HideRewardChoiceIcons()
        addon.questLog.turnInRewards = nil
    end)

    self.rewardChoiceIcons.questInfo.ratio.isHooked = true
end

function addon.questLog.ui:CreateLogRewardChoiceIcons()
    local parent = _G.QuestLogDetailScrollFrame or _G.QuestInfoRewardsFrame or _G.MapQuestInfoRewardsFrame
    if not parent then return end

    if not self.rewardChoiceIcons.questLog.ratio then
        self.rewardChoiceIcons.questLog.ratio = parent:CreateTexture()
        self.rewardChoiceIcons.questLog.ratio:SetTexture(
            addon.v2:IsEnabled() and addon.ui.v2:GetTexture("rxp-reward-upgrade") or "Interface/AddOns/" .. addonName ..
                "/Textures/rxp_logo-64")
        self.rewardChoiceIcons.questLog.ratio:SetSize(20, 20)
        self.rewardChoiceIcons.questLog.ratio:SetDrawLayer("OVERLAY", 1)
    end

    if self.rewardChoiceIcons.questLog.ratio.isHooked then return end

    if not self.rewardChoiceIcons.questLog.value then
        self.rewardChoiceIcons.questLog.value = parent:CreateTexture()
        self.rewardChoiceIcons.questLog.value:SetTexture(addon.v2:IsEnabled() and addon.ui.v2:GetTexture("rxp-reward-gold") or
                                                       "Interface/GossipFrame/VendorGossipIcon.blp")
        self.rewardChoiceIcons.questLog.value:SetSize(20, 20)
        self.rewardChoiceIcons.questLog.value:SetDrawLayer("OVERLAY", 1)
    end

    if _G.QuestInfo_Display then
        hooksecurefunc("QuestInfo_Display", function()
            local questInfoFrame = _G.QuestInfoFrame

            if questInfoFrame.questLog then
                if not GetSelectedQuest or (_G.QuestLogDetailScrollFrame and not questInfoFrame.mapView) then return end

                self:DisplayRewards(GetSelectedQuest(), questInfoFrame.rewardsFrame)
            elseif questInfoFrame.chooseItems then
                local questID, numChoices = GetQuestID(), GetNumQuestChoices()

                if not questID or questID <= 0 or numChoices <= 1 then return end

                if not addon.questLog.turnInRewards or addon.questLog.turnInRewards.questID ~= questID then
                    local sell, upgrade, options = addon.questLog:EvaluateChoices(questID, numChoices)

                    addon.questLog.turnInRewards = {questID = questID, sell = sell, upgrade = upgrade, options = options}
                end

                local rewards = addon.questLog.turnInRewards
                self:DisplayRewards(questID, questInfoFrame.rewardsFrame, rewards.sell, rewards.upgrade)

                if addon.IsGamePadEnabled() then return end

                if not addon.questTurnIn[questID] or addon.player.level == addon.player.maxlevel then return end

                if not (addon.settings.profile.enableItemUpgrades and
                        addon.settings.profile.enableQuestChoiceRecommendation) then return end

                local rewardChoice = rewards.upgrade
                if not (rewardChoice > 0 and rewards.options[rewardChoice] and rewards.options[rewardChoice].isUsable) then
                    rewardChoice = addon.settings.profile.enableQuestChoiceGoldRecommendation and rewards.sell
                end

                local rewardsFrame = questInfoFrame.rewardsFrame
                local rewardButton
                if rewardsFrame and rewardsFrame.RewardButtons then
                    rewardButton = rewardsFrame.RewardButtons[rewardChoice]
                else
                    local prefix = rewardsFrame and rewardsFrame:GetName() .. "QuestInfoItem" or "QuestInfoItem"

                    rewardButton = rewardChoice and rewardChoice > 0 and _G[prefix .. rewardChoice]
                end

                if rewardButton and _G.QuestInfoItem_OnClick then _G.QuestInfoItem_OnClick(rewardButton) end
            end
        end)
    end

    if not _G.QuestLogDetailScrollFrame then
        self.rewardChoiceIcons.questLog.ratio.isHooked = true
        return
    end

    if SelectQuestLogEntry and not QuestLogSetSelection then
        hooksecurefunc("SelectQuestLogEntry", function(questLogIndex)
            if questLogIndex and questLogIndex > 0 then
                self:DisplayRewards(select(8, GetQuestLogTitle(questLogIndex)))
            else
                self:HideRewardChoiceIcons()
            end
        end)
    end

    _G.QuestLogDetailScrollFrame:HookScript("OnHide", function() self:HideRewardChoiceIcons() end)

    if GetSelectedQuest or GetQuestLogSelection then
        _G.QuestLogDetailScrollFrame:HookScript("OnShow", function()
            if GetSelectedQuest then return self:DisplayRewards(GetSelectedQuest()) end

            local index = GetQuestLogSelection()
            if index and index > 0 then self:DisplayRewards(select(8, GetQuestLogTitle(index))) end
        end)
    end

    self.rewardChoiceIcons.questLog.ratio.isHooked = true
end

function addon.questLog.ui:DisplayRewards(questID, rewardsFrame, bestSellOption, bestRatioOption)
    self:HideRewardChoiceIcons()
    if not questID or questID <= 0 then return end

    local icons = bestSellOption and self.rewardChoiceIcons.questInfo or self.rewardChoiceIcons.questLog
    if not icons.ratio then return end

    if not bestSellOption then
        local numChoices = GetQuestLogInfo and GetNumQuestLogChoices(questID) or GetNumQuestLogChoices()
        if numChoices <= 1 then return end

        bestSellOption, bestRatioOption = addon.questLog:EvaluateChoices(questID, numChoices, true)
    end

    local isMap = rewardsFrame and rewardsFrame == _G.MapQuestInfoRewardsFrame
    local upgradeButton, sellButton
    if rewardsFrame and rewardsFrame.RewardButtons then
        upgradeButton = rewardsFrame.RewardButtons[bestRatioOption]
        sellButton = rewardsFrame.RewardButtons[bestSellOption]
    else
        local prefix = rewardsFrame and rewardsFrame:GetName() .. "QuestInfoItem" or "QuestLogItem"
        upgradeButton = _G[prefix .. bestRatioOption]
        sellButton = _G[prefix .. bestSellOption]
    end

    if addon.settings.profile.enableQuestChoiceGoldRecommendation and sellButton and sellButton:IsShown() then
        self:ShowRewardChoiceIcon(icons.value, sellButton, "BOTTOMRIGHT", 0, isMap and sellButton.Icon)

        if addon.itemUpgrades and bestRatioOption < 1 then upgradeButton = sellButton end
    end

    if upgradeButton and upgradeButton:IsShown() and
        (addon.settings.profile.enableQuestChoiceRecommendation or bestRatioOption < 1) then
        self:ShowRewardChoiceIcon(icons.ratio, upgradeButton, isMap and "TOPLEFT" or "TOPRIGHT",
                                  isMap and 0 or 2, isMap and upgradeButton.Icon)
    end
end

function addon.questLog.ui:GetGuideList(list, qid, mode)
    local output = ""
    local groups = {}
    local guides = {}

    for _, entry in pairs(list) do
        local step = entry.step
        local prepCheck = true
        local group = entry.group
        local questDB = addon.QuestDB[group] or addon.QuestDBLegacy or {}
        local isActive = questDB[qid] and questDB[qid].isActive
        local isPrepGuide = strlower(group):find("prep")

        if isPrepGuide and not next(addon.questsToPrepare) and not entry.guide.lowPrio then
            RXP.CalculateTotalXP(1, 1)
        end

        if mode == "turnin" and isPrepGuide and (isActive or addon.questsToPrepare[qid]) then prepCheck = false end

        if prepCheck and not entry.guide.lowPrio and addon.IsGuideActive(entry.guide) and
            addon.IsStepShown(step, "GroupCheck") and (step.group or addon.stepLogic.GroupCheck(step)) then
            if not guides[group] then
                guides[group] = {}
                table.insert(groups, group)
            end

            local solo = step.solo or not step.group
            guides[group][entry.name] = guides[group][entry.name] or solo
        end
    end

    table.sort(groups)

    for _, group in ipairs(groups) do
        local guideList = {}
        for guideName, solo in pairs(guides[group]) do
            local displayName = guideName
            if not solo then displayName = displayName .. L(" (Group)") end
            table.insert(guideList, displayName)
        end
        table.sort(guideList)
        output = output .. "\n   " .. group .. ":"

        for _, guide in ipairs(guideList) do output = output .. "\n     " .. guide end
    end

    return output
end

function addon.questLog.ui:ShowButtonTooltip(button)
    if button:IsForbidden() or _G.GameTooltip:IsForbidden() then return end

    _G.GameTooltip:SetOwner(button, "ANCHOR_BOTTOM", 0, -10)
    _G.GameTooltip:ClearLines()
    _G.GameTooltip:AddLine(button.tooltip)
    _G.GameTooltip:Show()
end

function addon.questLog.ui:UpdateButton(index)
    if type(index) ~= "number" or index > maxQuests then
        index = lastQuestLogIndex or GetQuestLogSelection and GetQuestLogSelection()
    end
    if not index then return end

    local button = self.questLogButton
    local anchor = _G.QuestLogExDetailScrollChildFrame or _G.QuestLogDetailScrollChildFrame
    if not anchor or anchor:IsForbidden() then return end

    if not button then
        button = CreateFrame("Button", "$parentRXP", anchor)
        button:SetWidth(32)
        button:SetHeight(32)
        button:SetPoint("TOPRIGHT", anchor, "TOPRIGHT", 0, 0)
        button:SetNormalTexture(addon.GetV1Texture("rxp_logo-64"))
        self.questLogButton = button

        button:SetScript("OnEnter", function(this) self:ShowButtonTooltip(this) end)
        button:SetScript("OnLeave", addon.ui.v2.Button_OnLeave)
    end

    local _, _, _, _, _, _, _, questID = GetQuestLogTitle(index)

    local showButton
    if questID then
        local tooltip = ""
        local separator = ""

        if addon.pickUpList[questID] then
            local pickUpList = self:GetGuideList(addon.pickUpList[questID], questID, "accept")
            if pickUpList ~= "" then
                tooltip = fmt("%s%s%s%s|r%s", tooltip, addon.icons.accept, addon.colors.tooltip,
                              L("Quest is being picked up at"), pickUpList)
                showButton = true
                separator = "\n\n"
            end
        end

        if addon.turnInList[questID] then
            local turnInList = self:GetGuideList(addon.turnInList[questID], questID, "turnin")
            if turnInList ~= "" then
                tooltip = fmt("%s%s%s%s%s|r%s", tooltip, separator, addon.icons.turnin, addon.colors.tooltip,
                              L("Quest is being turned in at"), turnInList)
                showButton = true
            end
        end

        if not showButton and addon.orphans:IsOrphaned(questID) then
            tooltip = fmt("%s%s%s%s%s|r", tooltip, separator, addon.icons.error, addon.colors.tooltip,
                          L("Quest is not part of any guide"))

            button:SetNormalTexture("Interface/AddOns/" .. addonName .. "/Textures/orphaned_quest-64")
            showButton = true
        else
            button:SetNormalTexture(addon.GetV1Texture("rxp_logo-64"))
        end
        button.tooltip = tooltip
    end

    if showButton then
        lastQuestLogIndex = index
        button:Show()
    else
        button:Hide()
    end
end

function addon.questLog.ui:SetItemTooltip(tooltip, tooltipInfo)
    if not addon.settings.profile.showGuideItemTooltips then return end
    if tooltip:IsForbidden() or _G.GameTooltip:IsForbidden() then return end

    local itemID
    if tooltipInfo then
        itemID = tooltipInfo.id
    else
        local _, link = tooltip:GetItem()
        itemID = type(link) == "string" and tonumber(link:match("item:(%d+)"))
    end

    local questID = itemID and addon.questItemList[itemID]
    local guideList = questID and addon.turnInList[questID]

    if guideList and #guideList > 0 then
        local activeGuides = {}
        local prefix = L("Item used in guide:\n")

        for _, entry in ipairs(guideList) do
            local step = entry.step
            local guide = entry.guide

            if addon.IsGuideActive(guide) and not guide.lowPrio and addon.IsStepShown(step, "GroupCheck") then
                local groupText = ""
                if step.group then groupText = L(" (Group)") end

                local guideName = prefix .. addon.icons.turnin .. entry.name .. groupText

                if not activeGuides[guideName] then
                    activeGuides[guideName] = true
                    tooltip:AddLine(guideName)
                    prefix = ""
                end
            end
        end
    end
end

addon.orphans = {questIDs = {}}

function addon.orphans:Setup()
    local hookedToggle = false

    hooksecurefunc(addon, "UpdateTheme", function() self:UpdateTheme() end)

    -- The quest log may load before or after Setup runs.
    local frame = CreateFrame("Frame")
    frame:RegisterEvent("ADDON_LOADED")
    frame:RegisterEvent("PLAYER_ENTERING_WORLD")
    frame:RegisterEvent("PLAYER_REGEN_DISABLED")
    frame:RegisterEvent("PLAYER_REGEN_ENABLED")

    frame:SetScript("OnEvent", function(_, ev, arg1)
        if ev == "ADDON_LOADED" then
            if not self.button and (arg1 == "Blizzard_QuestLog" or arg1 == "Blizzard_WorldMap") then
                self:SetupCleanupButton()
            end

        elseif ev == "PLAYER_ENTERING_WORLD" then
            self:SetupCleanupButton()

            if not hookedToggle then
                if _G.ToggleQuestLog then
                    hookedToggle = true
                    hooksecurefunc("ToggleQuestLog", function() self:SetupCleanupButton() end)
                elseif not self.button and _G.WorldMapFrame and _G.WorldMapFrame.HookScript then
                    hookedToggle = true
                    _G.WorldMapFrame:HookScript("OnShow", function() self:SetupCleanupButton() end)
                end
            end

        elseif self.button and (ev == "PLAYER_REGEN_DISABLED" or ev == "PLAYER_REGEN_ENABLED") then
            self.button:SetEnabled(ev == "PLAYER_REGEN_ENABLED")
        end
    end)

    self:SetupCleanupButton()
end

function addon.orphans:IsCurrentRoute(route)
    return route.guide == addon.currentGuide and route.step == addon.GetGuideProgress() and route.level ==
               UnitLevel("player") and route.hardcore == addon.settings.profile.hardcore and route.enableXpStepSkipping ==
               addon.settings.profile.enableXpStepSkipping and route.autoSkip ==
               (not (addon.isHidden or addon.settings.profile.disableAutoSkip))
end

function addon.orphans:Scan(work, onComplete)
    local route = {
        guide = addon.currentGuide,
        step = addon.GetGuideProgress(),
        level = UnitLevel("player"),
        hardcore = addon.settings.profile.hardcore,
        enableXpStepSkipping = addon.settings.profile.enableXpStepSkipping,
        autoSkip = not (addon.isHidden or addon.settings.profile.disableAutoSkip)
    }

    local frameStart
    local scan = coroutine.create(function()
        return work(self, function() if debugprofilestop() - frameStart >= 2 then coroutine.yield() end end, route)
    end)

    self.scan = scan

    local resume
    resume = function()
        if self.scan ~= scan then return end

        if InCombatLockdown() or not self:IsCurrentRoute(route) then
            self.scan = nil
            return
        end

        frameStart = debugprofilestop()

        local ok, result, index = coroutine.resume(scan)
        if ok and coroutine.status(scan) ~= "dead" then
            C_Timer.After(0, resume)
            return
        end

        self.scan = nil
        if ok then
            onComplete(self, result, index, route)
        else
            geterrorhandler()(result)
        end
    end

    C_Timer.After(0, resume)
end

function addon.orphans:ScanRouteQuests(guide, onQuest, checkpoint, firstStep, stopGuideKey, stopStep, onStep)
    if not guide or not guide.steps then return false end

    local routes = {{guide = guide, required = true, firstStep = firstStep}}
    local scanned = {}
    local unresolved
    local routeIndex = 1
    local route

    while routeIndex <= #routes do
        route = routes[routeIndex]
        routeIndex = routeIndex + 1

        local seen = {}
        local current, link, startStep = route.guide, route.links, route.firstStep or 1

        repeat
            if link then
                checkpoint()
                current = addon.ResolveNextGuide(current, link)
                checkpoint()
                current = addon:FetchGuide(current)
                if not current or not current.steps then
                    unresolved = unresolved or route.required
                    break
                end
            end

            local key = current.key or current

            if seen[key] then
                unresolved = unresolved or route.required
                break
            end

            -- A guide reached through a click still needs validation if an automatic route reaches it.
            if scanned[key] == true or scanned[key] == route.required then break end

            seen[key] = true

            if startStep == 1 or current.loop then scanned[key] = route.required end

            if stopGuideKey and not addon.stepLogic.SeasonCheck(current) then return end

            if link then
                if addon.currentGuide and current.key and current.key == addon.currentGuide.key then
                    current = addon.currentGuide
                else
                    current = addon.ProcessGuideTable(current)
                end
            end

            local step, links

            local scanQuest = function(tag, questID, element)
                if tag == "collect" and (element.subtract or element.checkObjectives) then
                    local objectiveQuestID = addon.GetQuestId(questID, current, true)

                    if objectiveQuestID ~= questID then
                        if onQuest(tag, questID, element, step, current, route.required) then
                            return true
                        end

                        questID = objectiveQuestID
                    end
                elseif element and tag ~= "acceptmap" and tag ~= "collect" then
                    questID = addon.GetQuestId(questID, current, tag == "complete" or tag:find("turnin", 1, true))
                end

                return onQuest(tag, questID, element, step, current, route.required)
            end

            local atStopGuide = stopGuideKey and current.key == stopGuideKey
            local lastStep = atStopGuide and math.min(stopStep, #current.steps) or #current.steps

            for index = stopGuideKey and startStep or 1, lastStep do
                checkpoint()

                step = current.steps[index]

                if step and (index >= startStep or current.loop or (step.sticky and step.active)) then
                    if not stopGuideKey then
                        for _, element in ipairs(step.elements or {}) do
                            if element.tag == "collect" and element.questId and element.questId > 0 and
                                scanQuest("collect", element.questId, element) then
                                return current, index
                            end

                            links = element.next or
                                        (element.tag == "skipto" and element.arg == "guide" and element.parent and
                                            element.target)

                            if links and links ~= "" then
                                routes[#routes + 1] = {
                                    guide = current,
                                    links = links,
                                    required = route.required and element.tag ~= "clicknext"
                                }
                            end
                        end
                    end

                    if addon.questLog:ScanGuide(current, scanQuest, index, index) then
                        return current, index
                    end

                    if onStep then onStep(current, step, index, route.required) end
                end
            end

            if atStopGuide then return current, stopStep end

            if current.loop and not stopGuideKey then break end

            link = current.next
            startStep = 1
        until not link or link == ""
    end

    if unresolved then return false end
end

function addon.orphans:ProtectsQuest(tag, questID, element, step)
    if tag:find("turnin", 1, true) then return true end

    local needsQuest = (tag == "complete" and not element.skipIfMissing and not element.textOnly) or
                           (tag == "collect" and (not element.textOnly or element.hideText) and
                               (element.objFlags == 0 or element.subtract or element.checkObjectives))

    if not needsQuest then return false end

    if addon.settings.profile.disableAutoSkip or addon.isHidden then return true end

    local onlyThisQuest
    for _, guard in ipairs(step.elements) do
        if guard.tag == "isOnQuest" and not guard.reverse and guard.questIds[1] == questID then
            onlyThisQuest = true

            for index = 2, #guard.questIds do
                if guard.questIds[index] ~= questID then
                    onlyThisQuest = false
                    break
                end
            end

            if onlyThisQuest then return false end
        end
    end
    return true
end

function addon.orphans:GetRouteQuests(guide, currentStep, checkpoint, report)
    if type(guide) ~= "table" or not guide.key or type(guide.steps) ~= "table" or #guide.steps == 0 then return end
    if type(currentStep) ~= "number" or currentStep < 1 or currentStep % 1 ~= 0 then return end
    if type(checkpoint) ~= "function" then return end
    if report ~= nil and type(report) ~= "table" then return end

    local startGuide = guide

    if not guide.standalone then
        local list = addon.guideList[guide.groupdisplayname or guide.group]

        if not list and guide.group then list = addon.guideList["*" .. guide.group] end

        if list then
            startGuide = addon:FetchGuide(list.defaultGroup_, list.defaultGuide_)

            if startGuide and startGuide.steps and startGuide.key ~= guide.key then
                startGuide = addon.ProcessGuideTable(startGuide)
            else
                startGuide = guide
            end
        end
    end

    local routeQuests = {}
    local matchedGuide

    while not matchedGuide do
        if report then
            report.questLog, report.accepted, report.missingAccepts = {}, {}, {}
            report.questCount, report.maximumSize, report.maximumStep = 0, 0, 0
            report.errorStep, report.stopStep, report.lastQuestAccepted = nil, nil, nil
        end

        matchedGuide = self:ScanRouteQuests(startGuide, function(tag, questID, element, _, current, required)
            if tag == "abandon" or tag:find("turnin", 1, true) then
                routeQuests[questID] = nil

                if report and required and not report.stopStep and not report.errorStep then
                    if element and not report.accepted[questID] and not report.missingAccepts[questID] and
                        not element.skipIfMissing then
                        local turnInText = tostring(element.text or questID):gsub("^[Tt]urn in", "")
                        report.missingAccepts[questID] = fmt("%s/%s/%s", tostring(questID), turnInText,
                                                             current.name or "")
                    end

                    if report.questLog[questID] then report.questCount = report.questCount - 1 end
                    report.questLog[questID] = nil
                end
            elseif tag == "accept" or tag == "acceptmultiple" or tag == "acceptmap" or tag == "daily" then
                routeQuests[questID] = true

                if report and required and not report.stopStep and not report.errorStep then
                    if not report.questLog[questID] then report.questCount = report.questCount + 1 end

                    report.questLog[questID] = tostring(element.text or questID):gsub("^Accept ", "")
                    report.accepted[questID] = true
                    report.missingAccepts[questID] = nil
                    report.lastQuestAccepted = report.questLog[questID]
                end
            end
        end, checkpoint, 1, guide.key, currentStep, report and function(_, step, index, required)
            if not required or report.stopStep or report.errorStep then return end

            if report.questCount > report.maximumSize then
                report.maximumSize = report.questCount
                report.maximumStep = step.index or index
            end

            if step.stop then
                report.stopStep = step.index or index
            elseif maxQuests and report.questCount > maxQuests then
                report.errorStep = step.index or index
            end
        end)

        if matchedGuide == false then return end

        if not matchedGuide then
            wipe(routeQuests)

            if startGuide == guide then break end

            startGuide = guide
        end
    end

    if self:ScanRouteQuests(guide, function(tag, questID, element, step)
        if self:ProtectsQuest(tag, questID, element, step) then routeQuests[questID] = true end
    end, checkpoint, currentStep) == false then return end

    return routeQuests
end

function addon.orphans:CanCleanup()
    local guide = addon.currentGuide

    if addon.player.hardcore or not guide or not guide.key or guide.empty then return false end

    return not (guide.group and strlower(guide.group):find("prep"))
end

function addon.orphans:IsOrphaned(questID)
    return self.questIDs[questID] == true and self:CanCleanup() and self:IsCurrentRoute(self.route)
end

function addon.orphans:GetQuests(checkpoint, route)
    local orphans = {}
    wipe(self.questIDs)

    if not self:CanCleanup() then return end

    local routeQuests = self:GetRouteQuests(route.guide, route.step, checkpoint)
    if not routeQuests then return end

    local title, level, isHeader, questID, category, questLink
    local categoryIndex = 0

    for index = 1, GetNumQuests() do
        title, level, _, isHeader, _, _, _, questID = GetQuestLogTitle(index)

        if isHeader then
            categoryIndex = index
            category = not addon.IsSecretValue(title) and title or nil
        elseif not addon.IsSecretValue(questID) and questID and questID > 0 then
            questLink = fmt("|cffffff00|Hquest:%d|h[%s]|h|r", questID,
                            not addon.IsSecretValue(title) and title or questID)

            if routeQuests[questID] then
                addon.comms.PrettyDebug("Orphans: %s (%d) kept (route)", questLink, questID)
            elseif addon.IsQuestComplete(questID, index) then
                addon.comms.PrettyDebug("Orphans: %s (%d) kept (complete)", questLink, questID)
            else
                orphans[#orphans + 1] = {
                    questLogTitleText = title,
                    level = not addon.IsSecretValue(level) and level or nil,
                    questID = questID,
                    questLogIndex = index,
                    category = category,
                    categoryIndex = categoryIndex
                }
                self.questIDs[questID] = true
            end
        end
    end

    self.route = route
    return orphans
end

function addon.orphans:AbandonQuest(questID, index)
    if InCombatLockdown() then return end

    if SetSelectedQuest then
        if CanAbandonQuest and not CanAbandonQuest(questID) then return end

        if IsOnQuest and not IsOnQuest(questID) then return end

        SetSelectedQuest(questID)
    else
        if not index or select(8, GetQuestLogTitle(index)) ~= questID then
            index = addon.GetLogIndexForQuestID(questID)

            if not index or select(8, GetQuestLogTitle(index)) ~= questID then return end
        end

        SelectQuestLogEntry(index)
    end

    SetAbandonQuest()
    AbandonQuest()
end

function addon.orphans:AbandonQuests(selectedQuests)
    if self.scan or InCombatLockdown() or not next(selectedQuests) then return end

    self:Scan(self.GetQuests, function(this, orphans)
        if not orphans then return end

        -- Abandon from the end of the quest log so earlier saved indexes stay valid.
        local quest
        for i = #orphans, 1, -1 do
            quest = orphans[i]
            if selectedQuests[quest.questID] then this:AbandonQuest(quest.questID, quest.questLogIndex) end
        end
    end)
end

function addon.orphans:ShowCleanup()
    if self.window or self.scan or InCombatLockdown() then return end

    self:Scan(self.GetQuests, self.ShowCleanupWindow)
end

function addon.orphans:ShowCleanupWindow(orphans)
    local hasOrphans = orphans and #orphans > 0
    local fullHeight, maxListHeight = 334, 240

    local AceGUI = LibStub("AceGUI-3.0")

    local window = addon.comms.CreateWindow(fmt("RestedXP %s", L("Cleanup Orphaned Quests")),
                                            (hasOrphans or not orphans) and 300 or 220, hasOrphans and fullHeight or 86)

    window:EnableResize(false)
    window:SetLayout("Table")
    window:SetUserData("table",
                       {columns = hasOrphans and {{weight = 1}, 80, 88} or {{weight = 1}}, spaceH = 8, spaceV = 10})
    window:PauseLayout()

    local prompt = AceGUI:Create("RXPV2CommsText")
    prompt:SetFontSize(11)

    if hasOrphans then
        prompt:SetText(L("Abandon the following quests?"))
    elseif orphans then
        prompt:SetText(L("No orphaned quests found."))
    else
        prompt:SetText(L("Quest cleanup is unavailable for this guide."))
    end

    prompt:SetFullWidth(true)
    prompt:SetUserData("cell", {colspan = 3})
    window:AddChild(prompt)

    local cancel = AceGUI:Create("RXPV2Button")
    cancel:SetText(hasOrphans and _G.CANCEL or _G.CLOSE)
    cancel:SetWidth(hasOrphans and 80 or 108)
    cancel:SetUserData("cell", {alignH = "right"})
    cancel:SetCallback("OnClick", function() window:Hide() end)

    local list
    if hasOrphans then
        local selectedQuests = {}

        local abandon = AceGUI:Create("RXPV2Button")
        abandon:SetText(_G.ABANDON_QUEST_ABBREV)
        abandon:SetFullWidth(true)

        abandon:SetCallback("OnClick", function()
            if not next(selectedQuests) then return end

            local questsToAbandon = CopyTable(selectedQuests)
            local questNames = {}
            for _, quest in ipairs(orphans) do
                if questsToAbandon[quest.questID] then
                    local questName = quest.questLogTitleText or _G.UNKNOWN
                    if quest.level then
                        questName = fmt("%s (%s %d)", questName, _G.LEVEL, quest.level)
                    end
                    questNames[#questNames + 1] = "- " .. questName
                end
            end

            addon.comms:ShowConfirmation(fmt("RestedXP %s", L("Cleanup Orphaned Quests")), L(
                                             "Abandon the following quests?") .. "\n\n" ..
                                             table.concat(questNames, "\n"), L("Confirm"), function()
                window:Hide()
                self:AbandonQuests(questsToAbandon)
            end, {width = 360, anchor = _G.StaticPopup1, autoHeight = true})
        end)

        list = AceGUI:Create("RXPV2ScrollFrame")
        list:SetLayout("Flow")
        list:SetFullWidth(true)
        list:SetHeight(maxListHeight)
        list:SetUserData("cell", {colspan = 3})
        list:PauseLayout()

        local clear = AceGUI:Create("RXPV2Button")
        clear:SetText(L("Clear All"))
        clear:SetWidth(96)

        clear:SetCallback("OnClick", function()
            wipe(selectedQuests)
            for _, row in ipairs(list.children) do if row.SetChecked then row:SetChecked(false) end end

            clear:SetDisabled(true)
            abandon:SetDisabled(true)
        end)

        local difficulty
        for _, quest in ipairs(orphans) do
            difficulty = GetQuestDifficulty and GetQuestDifficulty(quest.questID)
            if addon.IsSecretValue(difficulty) then difficulty = nil end

            quest.difficulty = difficulty or math.huge

            if difficulty and GetDifficultyColor then
                quest.difficultyColor = GetDifficultyColor(difficulty)
            elseif quest.level and GetQuestDifficultyColor then
                quest.difficultyColor = GetQuestDifficultyColor(quest.level)
            end
        end

        table.sort(orphans, function(a, b)
            if a.categoryIndex ~= b.categoryIndex then return a.categoryIndex < b.categoryIndex end

            if a.difficulty ~= b.difficulty then return a.difficulty < b.difficulty end

            local aLevel, bLevel = a.level or math.huge, b.level or math.huge
            if aLevel ~= bLevel then return aLevel < bLevel end

            return a.questLogIndex < b.questLogIndex
        end)

        local labelWidth = 0
        local categoryIndex, heading, row, title, difficultyColor
        for _, quest in ipairs(orphans) do
            if quest.categoryIndex ~= categoryIndex then
                categoryIndex = quest.categoryIndex

                if quest.category then
                    heading = AceGUI:Create("RXPV2SectionHeading")
                    heading:SetFullWidth(true)
                    heading:SetText(quest.category)
                    list:AddChild(heading)
                end
            end

            selectedQuests[quest.questID] = true

            row = AceGUI:Create("RXPV2OptionRow")
            row:SetFullWidth(true)

            row:SetSetting(selectedQuests, quest.questID, function(questID, checked)
                if not checked then selectedQuests[questID] = nil end

                clear:SetDisabled(not next(selectedQuests))
                abandon:SetDisabled(not next(selectedQuests))
            end)

            title = quest.questLogTitleText or _G.UNKNOWN
            if quest.level then title = fmt("%s (%s %d)", title, _G.LEVEL, quest.level) end

            difficultyColor = quest.difficultyColor
            if difficultyColor then
                title = fmt("|c%s%s|r",
                            addon.settings:RGBToString(difficultyColor.r, difficultyColor.g, difficultyColor.b), title)
            end

            row:SetLabel(title)
            labelWidth = math.max(labelWidth, row:GetLabelWidth())

            row:SetCallback("OnEnter", function(this)
                if addon.EnsureQuestData(quest.questID) then
                    addon.ui.v2.Hyperlink_OnEnter(this.frame, fmt("quest:%d", quest.questID))
                end
            end)

            row:SetCallback("OnLeave", function(this) addon.ActiveStepElementOnLeave(this.frame) end)

            list:AddChild(row)
        end

        window:SetWidth(math.min(math.max(300, math.ceil(labelWidth) + 80), UIParent:GetWidth() - 40))
        list:ResumeLayout()

        window:AddChildren(list, clear, cancel, abandon)
    else
        window:AddChild(cancel)
    end

    window:SetCallback("OnClose", function(this)
        self.window = nil
        this:Release()
    end)

    window:ResumeLayout()
    window:DoLayout()

    if list then
        local contentHeight = list:GetContentHeight()
        if contentHeight > 0 and contentHeight < maxListHeight then
            list:SetHeight(contentHeight)
            window:SetHeight(fullHeight - (maxListHeight - contentHeight))
        end
    end

    self.window = window

    if addon.game == "FOREVER" and _G.QuestMapFrame and _G.QuestMapFrame:IsShown() then
        window.frame:ClearAllPoints()
        window.frame:SetPoint("BOTTOMLEFT", _G.QuestMapFrame, "BOTTOMRIGHT", 20, 0)
    end
    window:Show()
end

function addon.orphans:GetQuestLogParentAndAbandon()
    local details = _G.QuestMapFrame and _G.QuestMapFrame.DetailsFrame
    if details and details.AbandonButton then
        return addon.game == "FOREVER" and _G.QuestMapFrame or details, details.AbandonButton
    end

    if _G.ClassicQuestLog and _G.QuestLogFrameAbandonButton then
        return _G.ClassicQuestLog, _G.QuestLogFrameAbandonButton
    end

    if _G.QuestLogExFrame and _G.QuestLogExFrameAbandonButton then
        return _G.QuestLogExFrame, _G.QuestLogExFrameAbandonButton
    end

    if (_G.QuestGuru or _G.QuestLogFrame) and _G.QuestLogFrameAbandonButton then
        return _G.QuestGuru or _G.QuestLogFrame, _G.QuestLogFrameAbandonButton
    end
end

function addon.orphans:RefreshCleanupButton()
    if not self.button then return end

    self.button:SetShown(not addon.isHidden and self:CanCleanup())

    local parent, abandon = self:GetQuestLogParentAndAbandon()
    self.button:ClearAllPoints()

    if parent and parent == _G.QuestMapFrame then
        if _G.WorldMapFrame and _G.WorldMapFrame.SidePanelToggle then
            self.button:SetPoint("RIGHT", _G.WorldMapFrame.SidePanelToggle, "LEFT", -4, 0)
        else
            self.button:SetPoint("RIGHT", parent, "BOTTOMLEFT", -36, 18)
        end
    elseif abandon and abandon:IsShown() then
        self.button:SetParent(abandon:GetParent())
        self.button:SetPoint("TOPLEFT", abandon, "BOTTOMLEFT", 0, -1)
    else
        self.button:SetPoint("BOTTOMLEFT", self.button:GetParent(), "BOTTOMLEFT", 20, 45)
    end
end

function addon.orphans:UpdateTheme()
    if not self.button then return end

    local filter = addon.v2:GetTextureFilter()

    if self.button.logo then
        self.button.logo:SetTexture(addon.ui.v2:GetTexture("rxp-icon-logo"), nil, nil, filter)
    else
        local logoPath = addon.v2:GetTheme().guideWindow.logo
        self.button:GetNormalTexture():SetTexture(logoPath, nil, nil, filter)
        self.button:GetDisabledTexture():SetTexture(logoPath, nil, nil, filter)
    end
end

function addon.orphans:SetupCleanupButton()
    if self.button then
        self:RefreshCleanupButton()
        return
    end

    local parent, abandon = self:GetQuestLogParentAndAbandon()
    if not parent and _G.UIParentLoadAddOn then
        pcall(_G.UIParentLoadAddOn, "Blizzard_WorldMap") -- Retail
        pcall(_G.UIParentLoadAddOn, "Blizzard_QuestLog") -- Classic
        parent, abandon = self:GetQuestLogParentAndAbandon()
    end

    if not parent or self.button then return end

    self.button = CreateFrame("Button", "RXPQuestLogCleanupButton", parent,
                              parent ~= _G.QuestMapFrame and "UIPanelButtonTemplate" or nil)

    if parent == _G.QuestMapFrame then
        self.button:SetSize(30, 30)
        self.button:RegisterForClicks("LeftButtonUp")

        local logo = self.button:CreateTexture(nil, "ARTWORK")
        logo:SetAllPoints(self.button)
        self.button:SetNormalTexture(logo)

        local disabledLogo = self.button:CreateTexture(nil, "ARTWORK")
        disabledLogo:SetAllPoints(self.button)
        disabledLogo:SetDesaturated(true)
        self.button:SetDisabledTexture(disabledLogo)
        self.button:SetHighlightTexture(addon.ui.v2:GetTexture("configurator-option-hover"), "BLEND")

        self.button.rxpTooltipText = L("Cleanup Orphaned Quests")
        self.button.rxpTooltipDescription = L("Cleanup obsolete or leftover quests")
        self.button:SetScript("OnEnter", addon.ui.v2.Button_OnEnter)
    else
        self.button:SetSize(200, 22)
        self.button:SetText(L("Cleanup Orphaned Quests"))

        local label = self.button:GetFontString()
        label:ClearAllPoints()
        label:SetPoint("LEFT", self.button, "LEFT", 26, 0)
        label:SetPoint("RIGHT", self.button, "RIGHT", -8, 0)
        label:SetJustifyH("LEFT")

        self.button.logo = self.button:CreateTexture(nil, "ARTWORK")
        self.button.logo:SetSize(14, 14)
        self.button.logo:SetPoint("LEFT", self.button, "LEFT", 8, 0)

        self.button:SetScript("OnEnter", function(this)
            if this:IsForbidden() or GameTooltip:IsForbidden() then return end

            GameTooltip:SetOwner(this, "ANCHOR_RIGHT")
            GameTooltip:SetText(L("Cleanup Orphaned Quests"), 1, 1, 1)
            GameTooltip:AddLine(L("Cleanup obsolete or leftover quests"), nil, nil, nil, true)
            GameTooltip:Show()
        end)
    end

    self.button:SetScript("OnLeave", addon.ui.v2.Button_OnLeave)
    self.button:SetScript("OnClick", function() self:ShowCleanup() end)

    self:UpdateTheme()
    self.button:SetEnabled(not InCombatLockdown())
    self:RefreshCleanupButton()

    parent:HookScript("OnShow", function() self:RefreshCleanupButton() end)
    if _G.WorldMapFrame and _G.QuestMapFrame and parent == _G.QuestMapFrame.DetailsFrame then
        _G.WorldMapFrame:HookScript("OnShow", function() self:RefreshCleanupButton() end)
    end
end
