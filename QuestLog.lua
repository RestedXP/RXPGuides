local addonName, addon = ...

local _G = _G

local GetNumQuests = C_QuestLog.GetNumQuestLogEntries or
                         _G.GetNumQuestLogEntries
local GetQuestLogTitle
if C_QuestLog.GetInfo then
    GetQuestLogTitle = function(index)
        local questInfo = C_QuestLog.GetInfo(index)
        if not questInfo then return end

        local questID = questInfo.questID
        return questInfo.title, questInfo.level, questInfo.suggestedGroup,
            questInfo.isHeader, questInfo.isCollapsed, nil,
            questInfo.frequency, questID
    end
else
    GetQuestLogTitle = _G.GetQuestLogTitle
end

local L = addon.locale.Get
local maxQuests

local questRewardChoiceIcons = {}
local questLogRewardChoiceIcons = {}

local function createRewardChoiceGlow(parent, icon)
    icon.glow = parent:CreateTexture(nil, "OVERLAY", nil, 0)

    icon.glow:SetTexture("Interface/Minimap/UI-Minimap-ZoomButton-Highlight")
    icon.glow:SetBlendMode("ADD")
    icon.glow:SetVertexColor(1, 0.72, 0.1, 0.9)
    icon.glow:SetSize(32, 32)
end

local function showRewardChoiceIcon(icon, rewardButton, point, x, y)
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
    icon:SetPoint(point, rewardButton, x, y)

    if icon.glow then
        icon.glow:SetParent(overlay)
        icon.glow:ClearAllPoints()
        icon.glow:SetPoint("CENTER", icon, "CENTER")
        icon.glow:Show()
    end

    icon:Show()
end

local function hideRewardChoiceIcons()
    for _, f in pairs(questRewardChoiceIcons) do
        if f.glow then f.glow:Hide() end
        if f.overlay then f.overlay:Hide() end
        if not f:IsForbidden() then f:Hide() end
    end

    for _, f in pairs(questLogRewardChoiceIcons) do
        if f.glow then f.glow:Hide() end
        if f.overlay then f.overlay:Hide() end
        if not f:IsForbidden() then f:Hide() end
    end
end

local function createRewardChoiceIcons()
    if not _G.QuestInfoRewardsFrame then return end

    if not questRewardChoiceIcons["ratio"] then
        questRewardChoiceIcons["ratio"] = _G.QuestInfoRewardsFrame:CreateTexture()
        questRewardChoiceIcons["ratio"]:SetTexture(addon.v2:IsEnabled() and
                                                         addon.ui.v2:GetTexture("rxp-reward-upgrade") or
                                                         "Interface/AddOns/" .. addonName .. "/Textures/rxp_logo-64")
        questRewardChoiceIcons["ratio"]:SetSize(20, 20)
        questRewardChoiceIcons["ratio"]:SetDrawLayer("OVERLAY", 1)
    end

    if questRewardChoiceIcons["ratio"].isHooked then return end

    if not questRewardChoiceIcons["value"] then
        questRewardChoiceIcons["value"] = _G.QuestInfoRewardsFrame:CreateTexture()
        questRewardChoiceIcons["value"]:SetTexture(addon.v2:IsEnabled() and
                                                         addon.ui.v2:GetTexture("rxp-reward-gold") or
                                                         "Interface/GossipFrame/VendorGossipIcon.blp")
        questRewardChoiceIcons["value"]:SetSize(20, 20)
        questRewardChoiceIcons["value"]:SetDrawLayer("OVERLAY", 1)
    end

    if addon.v2:IsEnabled() then
        createRewardChoiceGlow(_G.QuestInfoRewardsFrame, questRewardChoiceIcons["ratio"])
        createRewardChoiceGlow(_G.QuestInfoRewardsFrame, questRewardChoiceIcons["value"])
    end

    _G.QuestInfoRewardsFrame:HookScript("OnHide", hideRewardChoiceIcons)

    -- "OnShow" equivalent is handled by QuestAutomation function

    questRewardChoiceIcons["ratio"].isHooked = true
end

local function createLogRewardChoiceIcons()
    if not _G.QuestLogDetailScrollFrame then return end

    if not questLogRewardChoiceIcons["ratio"] then
        questLogRewardChoiceIcons["ratio"] = _G.QuestLogDetailScrollFrame:CreateTexture()
        questLogRewardChoiceIcons["ratio"]:SetTexture(addon.v2:IsEnabled() and
                                                            addon.ui.v2:GetTexture("rxp-reward-upgrade") or
                                                            "Interface/AddOns/" .. addonName .. "/Textures/rxp_logo-64")
        questLogRewardChoiceIcons["ratio"]:SetSize(20, 20)
        questLogRewardChoiceIcons["ratio"]:SetDrawLayer("OVERLAY", 1)
    end

    if questLogRewardChoiceIcons["ratio"].isHooked then return end

    if not questLogRewardChoiceIcons["value"] then
        questLogRewardChoiceIcons["value"] = _G.QuestLogDetailScrollFrame:CreateTexture()
        questLogRewardChoiceIcons["value"]:SetTexture(addon.v2:IsEnabled() and
                                                            addon.ui.v2:GetTexture("rxp-reward-gold") or
                                                            "Interface/GossipFrame/VendorGossipIcon.blp")
        questLogRewardChoiceIcons["value"]:SetSize(20, 20)
        questLogRewardChoiceIcons["value"]:SetDrawLayer("OVERLAY", 1)
    end

    if addon.v2:IsEnabled() then
        createRewardChoiceGlow(_G.QuestLogDetailScrollFrame, questLogRewardChoiceIcons["ratio"])
        createRewardChoiceGlow(_G.QuestLogDetailScrollFrame, questLogRewardChoiceIcons["value"])
    end

    -- Triggers on open and selection in Classic
    -- Only triggers on selection in Wrath
    hooksecurefunc("SelectQuestLogEntry", function(questLogIndex)
        hideRewardChoiceIcons()

        addon.DisplayQuestLogRewards(questLogIndex)
    end)

    -- Hide icons on quest log close to avoid mislabeled rewards
    _G.QuestLogDetailScrollFrame:HookScript("OnHide", hideRewardChoiceIcons)

    if addon.gameVersion > 20000 then
        -- Inefficient, but bypasses load order issues between helper functions
        _G.QuestLogDetailScrollFrame:HookScript("OnShow", function ()
            addon.DisplayQuestLogRewards()
        end)
    end

    questLogRewardChoiceIcons["ratio"].isHooked = true
end

local GetQuestLogSelection, GetNumQuestLogChoices = _G.GetQuestLogSelection,
                                                    _G.GetNumQuestLogChoices
local GetQuestLogChoiceInfo, GetQuestLogItemLink =
    _G.GetQuestLogChoiceInfo, _G.GetQuestLogItemLink

-- GetQuestLogChoiceInfo = function(arg1,...)
--     if C_QuestLog and C_QuestLog.GetInfo then
--         return _G.GetQuestLogChoiceInfo(arg1)
--     else
--         return _G.GetQuestLogChoiceInfo(arg1,...)
--     end
-- end

-- bestSellOption, bestRatioOption, options
local function evaluateQuestChoices(questID, numChoices, GetQuestItemInfo, GetQuestItemLink, GetQuestLogChoiceInfo)
    local hardCodedReward = addon.GetStepQuestReward(questID)

    -- If explicitly hard-coded .turnin reward choice, use that and exit
    if addon.settings.profile.enableQuestChoiceRecommendation
        and hardCodedReward > 0 then -- Quest has an explicit reward ID for .turnin step

        return -1, hardCodedReward, {}
    end

    -- Only support hard-coded turnin values on Retail
    if addon.gameVersion > 40000 then return -1, -1, {} end

    local options = {}
    local itemLink, isUsable, itemData

    -- Load choices data
    -- TODO retry or handle query failures
    for i = 1, numChoices do
        if GetQuestItemInfo then
            isUsable = select(5, GetQuestItemInfo("choice", i))
        else
            isUsable = select(5, GetQuestLogChoiceInfo(i,questID))
        end

        itemLink = GetQuestItemLink("choice", i)

        if addon.itemUpgrades and addon.settings:IsEnabled('enableTips', 'enableItemUpgrades') then
            itemData = addon.itemUpgrades:GetItemData(itemLink)

            if itemData then
                -- Returns nil if item not applicable
                itemData.comparisons = addon.itemUpgrades:CompareItemWeight(itemLink) or {}
                itemData.isUsable = isUsable

                options[i] = itemData
            end
        else
            itemData = addon.GetItemData(itemLink) or {}
            itemData.comparisons = {}
            itemData.isUsable = isUsable
            options[i] = itemData
        end
    end

    local bestSellOption, bestSellValue = -1, -1
    local bestRatioOption, bestRatioValue = -1, 0
    for choice, data in ipairs(options) do
        if data.sellPrice and data.sellPrice > bestSellValue then
            bestSellValue = data.sellPrice
            bestSellOption = choice
        end

        -- Check for best compared upgrade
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

function addon.HandleQuestRewards()
    local id = GetQuestID()
    if not id or id <= 0 or addon.questTurnIn[id] == false or addon.disabledQuests[id] then return end

    local numChoices = GetNumQuestChoices()

    -- Automatically complete quests with no user choice
    if numChoices <= 1 then
        GetQuestReward(1)
        addon:SendEvent("RXP_QUEST_TURNIN", id, numChoices, 1)
        return
    end

    -- Pull quest handling out for .turnin legacy/hard-coded choices
    local hardCodedReward = addon.GetStepQuestReward(id)

    -- If explicitly hard-coded .turnin reward choice, use that and exit
    -- Preserve simplest path for existing functionality
    if hardCodedReward > 0 and
        addon.settings.profile.enableQuestChoiceRecommendation then

        GetQuestReward(hardCodedReward)
        addon:SendEvent("RXP_QUEST_TURNIN", id, numChoices, hardCodedReward)

        -- Hard-coded, so exit early to keep recommendations and QuestLog portions simpler
        return
    end

    if not addon.settings.profile.enableTips or not addon.settings.profile.enableItemUpgrades then return end

    local bestSellOption, bestRatioOption, options = evaluateQuestChoices(id, numChoices, GetQuestItemInfo, GetQuestItemLink)

    if addon.gameVersion < 40000 and addon.settings.profile.enableQuestChoiceRecommendation then
        if bestRatioOption > 0 then
            local bestRatioFrame = QuestInfo_GetRewardButton(QuestInfoFrame.rewardsFrame, bestRatioOption)

            if bestRatioFrame then
                showRewardChoiceIcon(questRewardChoiceIcons["ratio"], bestRatioFrame, "TOPRIGHT", 0, 2)
            end
        end
    end

    if addon.gameVersion < 40000 and addon.settings.profile.enableQuestChoiceGoldRecommendation then
        local bestSellFrame = QuestInfo_GetRewardButton(QuestInfoFrame.rewardsFrame, bestSellOption)

        if bestSellFrame then
            if bestSellOption > 0 then
                showRewardChoiceIcon(questRewardChoiceIcons["value"], bestSellFrame, "BOTTOMRIGHT", 0, 0)
            end

            -- No calculated best upgrade, so add recommendation to value as well, only if weights added
            if addon.itemUpgrades and bestRatioOption < 1 then
                showRewardChoiceIcon(questRewardChoiceIcons["ratio"], bestSellFrame, "TOPRIGHT", 0, 2)
            end
        end
    end

    -- If auto rewards disabled, abort because not doing anything further
    -- also disables the auto picker if the quest is not in the guide
    if not (addon.settings.profile.enableQuestChoiceRecommendation and addon.questTurnIn[id]) then return end

    -- upgrade is more useful than selling
    if bestRatioOption > 0 then
        -- if isUsable, then automatically pick
        -- If not usable but recommended then leave the window open for user decision
        if options and options[bestRatioOption].isUsable then
            GetQuestReward(bestRatioOption)
            addon:SendEvent("RXP_QUEST_TURNIN", id, numChoices, bestRatioOption)
        end
    elseif bestSellOption > 0 then
        GetQuestReward(bestSellOption)
        addon:SendEvent("RXP_QUEST_TURNIN", id, numChoices, bestSellOption)
    end
end

-- Not hooked by createLogRewardChoiceIcons so never called on Retail
function addon.DisplayQuestLogRewards(questLogIndex)
    if not questLogIndex or type(questLogIndex) == "table" then
        questLogIndex = GetQuestLogSelection()
    end
    if questLogIndex < 1 then return end
    local questID = 0
    local numChoices

    if C_QuestLog and C_QuestLog.GetInfo then
        local o = C_QuestLog.GetInfo(questLogIndex)
        questID = o and o.questID
        numChoices = GetNumQuestLogChoices(questID)
    else
        questID = select(8, GetQuestLogTitle(questLogIndex))
        numChoices = GetNumQuestLogChoices()
    end

    if numChoices <= 1 then
        return
    end


    -- options third return only used for handleQuestComplete
    local bestSellOption, bestRatioOption, _ = evaluateQuestChoices(questID, numChoices, nil, GetQuestLogItemLink, GetQuestLogChoiceInfo)

    if addon.settings.profile.enableQuestChoiceRecommendation then
        -- Classic is QuestLogItem, Wrath+ is QuestInfoRewardsFrameQuestInfoItem
        local bestRatioFrame = _G['QuestLogItem' .. bestRatioOption] or
            QuestInfo_GetRewardButton(QuestInfoFrame.rewardsFrame, bestRatioOption)

        if bestRatioFrame then
            showRewardChoiceIcon(questLogRewardChoiceIcons["ratio"], bestRatioFrame, "TOPRIGHT", 0, 2)
        end
    end

    if addon.settings.profile.enableQuestChoiceGoldRecommendation then
        local bestSellFrame = _G['QuestLogItem' .. bestRatioOption] or
            QuestInfo_GetRewardButton(QuestInfoFrame.rewardsFrame, bestSellOption)

        if bestSellFrame then
            showRewardChoiceIcon(questLogRewardChoiceIcons["value"], bestSellFrame, "BOTTOMRIGHT", 0, 0)

            -- No calculated best upgrade, so add recommendation to value as well, only if weights added
            if addon.itemUpgrades and bestRatioOption < 1 then
                showRewardChoiceIcon(questLogRewardChoiceIcons["ratio"], bestSellFrame, "TOPRIGHT", 0, 2)
            end
        end
    end
end

function addon:SetupQuestLog()
    maxQuests = self.settings.profile.questLogSize or
        (self.game == "CLASSIC" and 20 or self.game == "FOREVER" and 40 or 25)
end

function addon:SetupQuestLogIcons()
    createRewardChoiceIcons()
    createLogRewardChoiceIcons()
end

local lastIndex

function addon.UpdateQuestButton(index)
    if type(index) ~= 'number' or index > maxQuests then
        index = lastIndex or
            _G.GetQuestLogSelection and _G.GetQuestLogSelection()
    end
    --print(maxQuests)
    if not index then return end
    local button = addon.questLogButton
    local anchor = _G.QuestLogExDetailScrollChildFrame or
                       _G.QuestLogDetailScrollChildFrame
    if not anchor or anchor:IsForbidden() then return end
    if not button then
        button = CreateFrame("Button", "$parentRXP", anchor)
        button:SetWidth(32)
        button:SetHeight(32)
        button:SetPoint("TOPRIGHT", anchor, "TOPRIGHT", 0, 0)
        button:SetNormalTexture(addon.GetV1Texture("rxp_logo-64"))
        addon.questLogButton = button

        local function tpOnEnter(self)
            if self:IsForbidden() or _G.GameTooltip:IsForbidden() then
                return
            end
            _G.GameTooltip:SetOwner(self, "ANCHOR_BOTTOM", 0, -10)
            _G.GameTooltip:ClearLines()
            _G.GameTooltip:AddLine(self.tooltip)
            _G.GameTooltip:Show()
        end
        button:SetScript("OnEnter", tpOnEnter)
        button:SetScript("OnLeave", addon.ui.v2.Button_OnLeave)

    end
    local questLogTitleText, level, questTag, isHeader, isCollapsed, isComplete,
          frequency, questID = GetQuestLogTitle(index)
    local showButton
    local function GetGuideList(list,qid,mode)
        -- local guides = {}
        local output = ""
        local groups = {}
        local guides = {}
        for _, entry in pairs(list) do
            local step = entry.step
            local prepCheck = true
            local group = entry.group
            local QuestDB = addon.QuestDB[group] or addon.QuestDBLegacy or {}
            local isActive = QuestDB[qid] and QuestDB[qid].isActive
            local isPrepGuide = strlower(group):find("prep")
            if isPrepGuide and not next(addon.questsToPrepare) and not entry.guide.lowPrio then
                RXP.CalculateTotalXP(1,1)
            end
            if mode == "turnin" and isPrepGuide and
                 (isActive or addon.questsToPrepare[qid]) then
                prepCheck = false
            end
            if prepCheck and not entry.guide.lowPrio and
                 addon.IsGuideActive(entry.guide) and
                  addon.IsStepShown(step,"GroupCheck") and
                  (step.group or addon.stepLogic.GroupCheck(step)) then
                    --print(entry.guide.name,entry.guide.lowPrio)
                if not guides[group] then
                    guides[group] = {}
                    table.insert(groups, group)
                end
                local solo = step.solo or not step.group
                local grpTbl = guides[entry.group]
                grpTbl[entry.name] = grpTbl[entry.name] or solo
                --print(entry.name,entry.group,solo,qid)
            end
        end
        table.sort(groups)
        for _, group in ipairs(groups) do
            local guideList = {}
            for guide,solo in pairs(guides[group]) do
                local suffix = ""
                if not solo then
                    suffix = L" (Group)"
                end
                table.insert(guideList, guide .. suffix)
            end
            table.sort(guideList)
            output = output .. "\n   " .. group .. ":"
            for _, guide in ipairs(guideList) do
                output = output .. "\n     " .. guide
            end
        end
        return output
    end

    if questID then
        local tooltip = ""
        local separator = ""
        if addon.pickUpList[questID] then
            local pickUpList = GetGuideList(addon.pickUpList[questID],questID,"accept")
            if pickUpList ~= "" then
                tooltip = format("%s%s%s%s|r%s", tooltip, addon.icons.accept,
                                 addon.colors.tooltip,
                                 L("Quest is being picked up at"), pickUpList)
                showButton = true
                separator = "\n\n"
            end
        end
        if addon.turnInList[questID] then
            local turnInList = GetGuideList(addon.turnInList[questID],questID,"turnin")
            if turnInList ~= "" then
                tooltip = format("%s%s%s%s%s|r%s", tooltip, separator,
                                 addon.icons.turnin, addon.colors.tooltip,
                                 L("Quest is being turned in at"), turnInList)
                showButton = true
            end
        end

        -- If showButton, then it's a pickUp or turnIn, without the table lookup cost
        if not showButton and addon.orphans:IsOrphaned(questID) then
            tooltip = format("%s%s%s%s%s|r", tooltip, separator,
                                addon.icons.error, addon.colors.tooltip,
                                L("Quest is not part of any guide"))

            button:SetNormalTexture("Interface/AddOns/" .. addonName ..
                                        "/Textures/orphaned_quest-64")
            showButton = true
        else
            -- Inefficient, but set back to default texture in case of orphans
            button:SetNormalTexture(addon.GetV1Texture("rxp_logo-64"))
        end
        button.tooltip = tooltip
    end

    if showButton then
        lastIndex = index
        button:Show()
    else
        button:Hide()
    end
end

if _G.QuestLog_SetSelection then
    hooksecurefunc("QuestLog_SetSelection", addon.UpdateQuestButton)
end

local function SetItemTooltip(tooltip, tooltipInfo)
    if not addon.settings.profile.showGuideItemTooltips then return end
    if tooltip:IsForbidden() or _G.GameTooltip:IsForbidden() then return end

    local id
    if tooltipInfo then
        id = tooltipInfo.id
    else
        local _, link = tooltip:GetItem()
        id = type(link) == "string" and tonumber(link:match("item:(%d+)"))
    end

    local questId = id and addon.questItemList[id]
    local guideList = questId and addon.turnInList[questId]

    if guideList and #guideList > 0 then
        local activeGuides = {}
        local prefix = L("Item used in guide:\n")
        for _, entry in ipairs(guideList) do
            local step = entry.step
            local guide = entry.guide
            if addon.IsGuideActive(guide) and not guide.lowPrio and
                addon.IsStepShown(step,"GroupCheck") then
                    local groupText = ""
                    if step.group then
                        groupText = L" (Group)"
                    end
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

if _G.TooltipDataProcessor then
    _G.TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Item,
                                               SetItemTooltip)
else
    _G.GameTooltip:HookScript("OnTooltipSetItem", SetItemTooltip)
end

local SetAbandonQuest = C_QuestLog.SetAbandonQuest or _G.SetAbandonQuest
local AbandonQuest = C_QuestLog.AbandonQuest or _G.AbandonQuest
local GetQuestDifficulty = C_PlayerInfo and C_PlayerInfo.GetContentDifficultyQuestForPlayer
local GetDifficultyColor = _G.GetDifficultyColor
local GetQuestDifficultyColor = _G.GetQuestDifficultyColor

function addon.ScanGuideQuests(guide, onQuest, firstStep, lastStep, checkpoint)
    local step, questID, tag, result

    for index = firstStep or 1, math.min(lastStep or #guide.steps, #guide.steps) do
        if checkpoint then checkpoint() end
        step = guide.steps[index]

        if step then
            questID = tonumber(step.qremove)
            if questID then
                result = onQuest("abandon", questID)
                if result ~= nil then return result, index end
            end

            if step.elements then
                for _, element in ipairs(step.elements) do
                    tag = element.tag
                    if tag == "accept" or tag == "acceptmultiple" or tag == "acceptmap" or tag == "daily"
                        or tag == "turnin" or tag == "turninmultiple" or tag == "dailyturnin"
                        or tag == "complete" or tag == "abandon"
                    then
                        for _, id in ipairs(element.ids or {tag == "acceptmap" and element.id or element.questId}) do
                            result = onQuest(tag, id, element)
                            if result ~= nil then return result, index end
                        end
                    end
                end
            end
        end
    end
end

addon.orphans = {questIDs = {}}

function addon.orphans:IsCurrentRoute(route)
    return route.guide == addon.currentGuide
        and route.step == addon.GetGuideProgress()
        and route.level == UnitLevel("player")
        and route.hardcore == addon.settings.profile.hardcore
        and route.enableXpStepSkipping == addon.settings.profile.enableXpStepSkipping
        and route.autoSkip == (not (addon.isHidden or addon.settings.profile.disableAutoSkip))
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
        return work(self, function()
            if debugprofilestop() - frameStart >= 2 then coroutine.yield() end
        end, route)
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

function addon.orphans:ScanRouteQuests(
    guide, onQuest, checkpoint, firstStep, stopGuideKey, stopStep, onStep
)
    if not guide or not guide.steps then return false end

    local routes = {
        {guide = guide, required = true, firstStep = firstStep}
    }
    local scanned = {}
    local unresolved
    local routeIndex, route = 1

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
            if scanned[key] == true or scanned[key] == route.required then
                break
            end

            seen[key] = true

            if startStep == 1 or current.loop then
                scanned[key] = route.required
            end

            if stopGuideKey and not addon.stepLogic.SeasonCheck(current) then
                return
            end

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
                    questID = addon.GetQuestId(
                        questID,
                        current,
                        tag == "complete" or tag:find("turnin", 1, true)
                    )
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
                            if element.tag == "collect"
                                and element.questId
                                and element.questId > 0
                                and scanQuest("collect", element.questId, element)
                            then
                                return current, index
                            end

                            links = element.next or (element.tag == "skipto" and element.arg == "guide"
                                and element.parent and element.target)

                            if links and links ~= "" then
                                routes[#routes + 1] = {
                                    guide = current,
                                    links = links,
                                    required = route.required and element.tag ~= "clicknext"
                                }
                            end
                        end
                    end

                    if addon.ScanGuideQuests(current, scanQuest, index, index) then
                        return current, index
                    end

                    if onStep then
                        onStep(current, step, index, route.required)
                    end
                end
            end

            if atStopGuide then
                return current, stopStep
            end

            if current.loop and not stopGuideKey then
                break
            end

            link = current.next
            startStep = 1
        until not link or link == ""
    end

    if unresolved then return false end
end

function addon.orphans:ProtectsQuest(tag, questID, element, step)
    if tag:find("turnin", 1, true) then
        return true
    end

    local needsQuest =
        (tag == "complete" and not element.skipIfMissing and not element.textOnly)
        or (tag == "collect" and (not element.textOnly or element.hideText)
            and (element.objFlags == 0 or element.subtract or element.checkObjectives))
    if not needsQuest then
        return false
    end

    if addon.settings.profile.disableAutoSkip or addon.isHidden then
        return true
    end

    local onlyThisQuest
    for _, guard in ipairs(step.elements) do
        if guard.tag == "isOnQuest"
            and not guard.reverse
            and guard.questIds[1] == questID
        then
            onlyThisQuest = true

            for index = 2, #guard.questIds do
                if guard.questIds[index] ~= questID then
                    onlyThisQuest = false
                    break
                end
            end

            if onlyThisQuest then
                return false
            end
        end
    end
    return true
end

function addon.orphans:GetRouteQuests(guide, currentStep, checkpoint, report)
    if type(guide) ~= "table" or not guide.key
        or type(guide.steps) ~= "table" or #guide.steps == 0
        or type(currentStep) ~= "number" or currentStep < 1 or currentStep % 1 ~= 0
        or type(checkpoint) ~= "function"
        or (report ~= nil and type(report) ~= "table")
    then
        return
    end

    local startGuide = guide

    if not guide.standalone then
        local list = addon.guideList[guide.groupdisplayname or guide.group]

        if not list and guide.group then
            list = addon.guideList["*" .. guide.group]
        end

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

        matchedGuide = self:ScanRouteQuests(
            startGuide,
            function(tag, questID, element, _, current, required)
                if tag == "abandon" or tag:find("turnin", 1, true) then
                    routeQuests[questID] = nil
                    if report and required and not report.stopStep and not report.errorStep then
                        if element and not report.accepted[questID]
                            and not report.missingAccepts[questID]
                            and not element.skipIfMissing
                        then
                            report.missingAccepts[questID] = format(
                                "%s/%s/%s",
                                tostring(questID),
                                (tostring(element.text or questID):gsub("^[Tt]urn in", "")),
                                current.name or ""
                            )
                        end
                        if report.questLog[questID] then
                            report.questCount = report.questCount - 1
                        end
                        report.questLog[questID] = nil
                    end
                elseif tag == "accept" or tag == "acceptmultiple"
                    or tag == "acceptmap" or tag == "daily"
                then
                    routeQuests[questID] = true
                    if report and required and not report.stopStep and not report.errorStep then
                        if not report.questLog[questID] then
                            report.questCount = report.questCount + 1
                        end
                        report.questLog[questID] = tostring(element.text or questID):gsub("^Accept ", "")
                        report.accepted[questID] = true
                        report.missingAccepts[questID] = nil
                        report.lastQuestAccepted = report.questLog[questID]
                    end
                end
            end,
            checkpoint,
            1,
            guide.key,
            currentStep,
            report and function(_, step, index, required)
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
            end
        )

        if matchedGuide == false then
            return
        end

        if not matchedGuide then
            wipe(routeQuests)

            if startGuide == guide then
                break
            end

            startGuide = guide
        end
    end

    if self:ScanRouteQuests(guide, function(tag, questID, element, step)
        if self:ProtectsQuest(tag, questID, element, step) then
            routeQuests[questID] = true
        end
    end, checkpoint, currentStep) == false then
        return
    end

    return routeQuests
end

function addon.orphans:CanCleanup()
    local guide = addon.currentGuide

    if addon.player.hardcore or not guide or not guide.key or guide.empty then
        return false
    end

    return not (guide.group and strlower(guide.group):find("prep"))
end

function addon.orphans:IsOrphaned(questID)
    return self.questIDs[questID] == true
        and self:CanCleanup()
        and self:IsCurrentRoute(self.route)
end

function addon.orphans:GetQuests(checkpoint, route)
    local orphans = {}
    wipe(self.questIDs)

    if not self:CanCleanup() then
        return
    end

    local routeQuests = self:GetRouteQuests(route.guide, route.step, checkpoint)
    if not routeQuests then
        return
    end

    local title, level, isHeader, questID, category, questLink
    local categoryIndex = 0

    for index = 1, GetNumQuests() do
        title, level, _, isHeader, _, _, _, questID = GetQuestLogTitle(index)

        if isHeader then
            categoryIndex = index
            category = not addon.IsSecretValue(title) and title or nil
        elseif not addon.IsSecretValue(questID)
            and questID
            and questID > 0
        then
            questLink = format(
                "|cffffff00|Hquest:%d|h[%s]|h|r",
                questID,
                not addon.IsSecretValue(title) and title or questID
            )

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
    if InCombatLockdown() then
        return
    end

    if C_QuestLog.SetSelectedQuest then
        if C_QuestLog.CanAbandonQuest and not C_QuestLog.CanAbandonQuest(questID) then
            return
        end

        if C_QuestLog.IsOnQuest and not C_QuestLog.IsOnQuest(questID) then
            return
        end

        C_QuestLog.SetSelectedQuest(questID)
    else
        if not index or select(8, GetQuestLogTitle(index)) ~= questID then
            index = addon.GetLogIndexForQuestID(questID)

            if not index or select(8, GetQuestLogTitle(index)) ~= questID then
                return
            end
        end

        _G.SelectQuestLogEntry(index)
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
            if selectedQuests[quest.questID] then
                this:AbandonQuest(quest.questID, quest.questLogIndex)
            end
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

    local window = addon.comms.CreateWindow(
        format("RestedXP %s", L("Cleanup Orphaned Quests")),
        (hasOrphans or not orphans) and 300 or 220,
        hasOrphans and fullHeight or 86
    )

    window:EnableResize(false)
    window:SetLayout("Table")
    window:SetUserData("table", {
        columns = hasOrphans and {{weight = 1}, 80, 88} or {{weight = 1}},
        spaceH = 8,
        spaceV = 10
    })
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
    cancel:SetCallback("OnClick", function()
        window:Hide()
    end)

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
                        questName = format("%s (%s %d)", questName, _G.LEVEL, quest.level)
                    end
                    questNames[#questNames + 1] = "- " .. questName
                end
            end

            addon.comms:ShowConfirmation(
                format("RestedXP %s", L("Cleanup Orphaned Quests")),
                L("Abandon the following quests?") .. "\n\n" .. table.concat(questNames, "\n"),
                L("Confirm"),
                function()
                    window:Hide()
                    self:AbandonQuests(questsToAbandon)
                end,
                {width = 360, anchor = _G.StaticPopup1, autoHeight = true}
            )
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
            for _, row in ipairs(list.children) do
                if row.SetChecked then row:SetChecked(false) end
            end

            clear:SetDisabled(true)
            abandon:SetDisabled(true)
        end)

        local difficulty
        for _, quest in ipairs(orphans) do
            difficulty = GetQuestDifficulty and GetQuestDifficulty(quest.questID)
            if addon.IsSecretValue(difficulty) then
                difficulty = nil
            end

            quest.difficulty = difficulty or math.huge

            if difficulty and GetDifficultyColor then
                quest.difficultyColor = GetDifficultyColor(difficulty)
            elseif quest.level and GetQuestDifficultyColor then
                quest.difficultyColor = GetQuestDifficultyColor(quest.level)
            end
        end

        table.sort(orphans, function(a, b)
            if a.categoryIndex ~= b.categoryIndex then
                return a.categoryIndex < b.categoryIndex
            end

            if a.difficulty ~= b.difficulty then
                return a.difficulty < b.difficulty
            end

            local aLevel, bLevel = a.level or math.huge, b.level or math.huge
            if aLevel ~= bLevel then
                return aLevel < bLevel
            end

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
            if quest.level then
                title = format("%s (%s %d)", title, _G.LEVEL, quest.level)
            end

            difficultyColor = quest.difficultyColor
            if difficultyColor then
                title = format(
                    "|c%s%s|r",
                    addon.settings:RGBToString(
                        difficultyColor.r,
                        difficultyColor.g,
                        difficultyColor.b
                    ),
                    title
                )
            end

            row:SetLabel(title)
            labelWidth = math.max(labelWidth, row:GetLabelWidth())

            row:SetCallback("OnEnter", function(this)
                if addon.EnsureQuestData(quest.questID) then
                    addon.ui.v2.Hyperlink_OnEnter(this.frame, format("quest:%d", quest.questID))
                end
            end)

            row:SetCallback("OnLeave", function(this)
                addon.ActiveStepElementOnLeave(this.frame)
            end)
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

-- function addon.GetQuestLog()
--     if addon.orphans.scan then return end

--     local report
--     addon.orphans:Scan(function(this, checkpoint, route)
--         if not route.guide or not route.guide.steps then return end
--         report = {}
--         return this:GetRouteQuests(route.guide, route.step, checkpoint, report)
--     end, function(_, routeQuests)
--         if not routeQuests or not report then return end

--         print("\n\nGuide: " .. addon.currentGuide.name)
--         for questID, questName in pairs(report.questLog) do
--             print(format("%s (%s)", questName, tostring(questID)))
--         end

--         print("QuestLog length: " .. report.questCount)
--         print(format(
--             "QuestLog maximum size: %d - step %d",
--             report.maximumSize,
--             report.maximumStep
--         ))

--         if report.stopStep then
--             print(format("Stopped at step %d", report.stopStep))
--         elseif report.errorStep then
--             print(format(
--                 "Error at step %d: Quest log length greater than %d",
--                 report.errorStep,
--                 maxQuests
--             ))
--             print("Last Quest Accepted: " .. tostring(report.lastQuestAccepted))
--         end

--         local prefix = "\n\nQuests missing an accept step:\n"
--         for _, missingAccept in pairs(report.missingAccepts) do
--             if not missingAccept:find("A Donation of") then
--                 print(prefix .. missingAccept)
--                 prefix = ""
--             end
--         end
--     end)
-- end


local maxQLogSize = 0
local maxIndex = 0
function addon.GetQuestLog(QL, LT, guide, silent, stopGuide, stopStep)
    -- local maxQuests = addon.settings.profile.questLogSize or
    --     (addon.game == "CLASSIC" and 20 or addon.game == "FOREVER" and 40 or 25)
    if not (QL and LT) then
        QL = {}
        LT = {}
        guide = guide or addon.currentGuide
    end
    local name = guide.name
    local group = addon.functions
    local qError
    local eStep
    local stop
    local lastQuestAccepted
    if not (guide and addon.stepLogic.SeasonCheck(guide)) then return end
    for _, step in ipairs(guide.steps) do
        if not guide.disabledungeons or addon.stepLogic.DungeonCheck(step,guide) then
            local remove = tonumber(step.qremove)
            if remove then
                QL[remove] = nil
            end
            for en, element in pairs(step.elements) do
                local ids
                if element.tag == "accept" or element.tag == "daily" then
                    local id = element.questId or element.ids[1]
                    id = addon.GetQuestId(id,guide)
                    local qname = element.text or tostring(id)
                    LT[id] = false
                    qname = qname:gsub("^Accept ", "")
                    lastQuestAccepted = qname
                    QL[id] = qname
                elseif element.tag and (element.tag:find("turnin") or element.tag == "abandon") then
                    ids = element.ids or {element.questId}
                    for _,id in pairs(ids) do
                        id = addon.GetQuestId(id,guide)
                        if LT[id] == nil and not element.skipIfMissing then
                            local t = id .. "/" ..
                                        (element.text or tostring(id)) ..
                                        "/" .. guide.name
                            LT[id] = t:gsub("^[Tt]urn in", "")
                        end
                        QL[id] = nil
                    end
                end
            end
            local nQuests = 0
            for n in pairs(QL) do nQuests = nQuests + 1 end
            if nQuests > maxQLogSize then
                maxIndex = step.index
                maxQLogSize = nQuests
            end
            if (not silent and (nQuests > maxQuests or step.stop)) or (stopGuide == guide.key and stopStep == step.index) then
                qError = true
                eStep = step
                stop = step.stop
                break
            end
        end
    end

    if not silent then
        local n = 0
        print("\n\nGuide: " .. name)
        for i, v in pairs(QL) do
            print(format("%s (%d)", v:gsub("^Accept ", ""), i))
            n = n + 1
        end
        print("QuestLog length: " .. n)
        print(format("QuestLog maximum size: %d - step %d",maxQLogSize,maxIndex))
        maxQLogSize = 0
        maxIndex = 0
    end
    if qError then
        if not silent then
            if stop then
                print(format("Stopped at step %d", eStep.index or 0))
            else
                print(format("Error at step %d: Quest log length greater than " ..
                                maxQuests, eStep.index or 0))
                print('Last Quest Accepted: ',lastQuestAccepted)
            end
        end
    else
        local nextGroup,nextName = group.next(false,guide)
        local nextGuide = addon:FetchGuide(nextGroup,nextName)
        if nextGuide and nextGuide.steps then
            nextGuide = addon.ProcessGuideTable(nextGuide)
            if guide.key ~= nextGuide.key then
                return addon.GetQuestLog(QL, LT, nextGuide, silent, stopGuide, stopStep)
            end
        elseif eStep and not silent then
            addon.comms.PrettyPrint("Error at step %d (%s)", eStep.index or 0,guide.name)
        end
    end

    if not silent then
        local prefix = "\n\nQuests missing an accept step:\n"
        for _, v in pairs(LT) do
            if type(v) == "string" and not v:find("A Donation of") then
                print(prefix .. v)
                prefix = ""
            end
        end
    end
    return QL
end
