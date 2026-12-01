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

function addon:SetupQuestLog()
    maxQuests = self.settings.profile.questLogSize or
        (self.game == "CLASSIC" and 20 or self.game == "FOREVER" and 40 or 25)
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
local GetAbandonQuest = C_QuestLog.GetAbandonQuest or _G.GetAbandonQuestName
local GetQuestDifficulty = C_PlayerInfo and C_PlayerInfo.GetContentDifficultyQuestForPlayer
local GetDifficultyColor = _G.GetDifficultyColor
local GetQuestDifficultyColor = _G.GetQuestDifficultyColor
local PopupAbandonButton

addon.orphans = {questIDs = {}}

function addon.orphans:Scan(work, onComplete)
    local guide, step, level = addon.currentGuide, addon.GetGuideProgress(), UnitLevel("player")
    local frameStart
    local scan = coroutine.create(function()
        return work(self, function()
            if debugprofilestop() - frameStart >= 2 then coroutine.yield() end
        end, guide, step, level)
    end)
    self.scan = scan

    local resume
    resume = function()
        if self.scan ~= scan then return end
        if InCombatLockdown() or guide ~= addon.currentGuide or step ~= addon.GetGuideProgress()
            or level ~= UnitLevel("player")
        then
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
            onComplete(result, index)
        else
            geterrorhandler()(result)
        end
    end
    C_Timer.After(0, resume)
end

function addon.orphans:GetLinkedGuide(guide, seen, checkpoint)
    local group, name, linkedGuide, key
    local hardcore = addon.settings.profile.hardcore

    while guide and guide.next do
        linkedGuide = nil
        for target in guide.next:gmatch("[^;]+") do
            checkpoint()
            group, name = target:match("^%s*(.-)%s*\\%s*(.-)%s*$")
            linkedGuide = addon:FetchGuide(group or guide.group, name or strtrim(target))
            if linkedGuide and addon.IsGuideActive(linkedGuide) then break end
        end

        if not linkedGuide then return end
        if addon.stepLogic.SeasonCheck(linkedGuide)
            and (not linkedGuide.hardcore or hardcore)
            and (not linkedGuide.softcore or not hardcore)
        then
            return linkedGuide
        end

        key = linkedGuide.key or linkedGuide
        if seen[key] then return end
        seen[key] = true
        guide = linkedGuide
    end
end

function addon.orphans:ScanRouteQuests(guide, onQuest, checkpoint, firstStep, stopGuideKey, stopStep)
    local seen = {}
    local matched, stepIndex

    while guide and guide.steps do
        seen[guide.key or guide] = true
        if stopGuideKey and not addon.stepLogic.SeasonCheck(guide) then return end

        matched, stepIndex = addon.ScanGuideQuests(guide, function(tag, questID, element)
            return onQuest(tag, element and addon.GetQuestId(questID, guide) or questID, element)
        end, firstStep, guide.key == stopGuideKey and stopStep or nil, checkpoint)

        if matched then return guide, stepIndex end
        if matched == false then return end
        if stopGuideKey and guide.key == stopGuideKey then return guide, stopStep end

        if not guide.next or guide.next == "" then return end

        guide = self:GetLinkedGuide(guide, seen, checkpoint)
        if not guide or not guide.steps or seen[guide.key or guide] then return false end

        guide = addon.ProcessGuideTable(guide, checkpoint)
        firstStep = 1
    end
end

function addon.orphans:GetRouteQuests(guide, currentStep, checkpoint)
    local startGuide = guide
    if not guide.standalone then
        local list = addon.guideList[guide.groupdisplayname or guide.group]
        if not list and guide.group then
            list = addon.guideList["*" .. guide.group]
        end
        if list then
            startGuide = addon:FetchGuide(list.defaultGroup_, list.defaultGuide_)
            if startGuide and startGuide.steps and startGuide.key ~= guide.key then
                startGuide = addon.ProcessGuideTable(startGuide, checkpoint)
            else
                startGuide = guide
            end
        end
    end

    local routeQuests = {}
    while not self:ScanRouteQuests(startGuide, function(tag, questID)
        if tag == "abandon" or tag:find("turnin", 1, true) then
            routeQuests[questID] = nil
        elseif tag ~= "complete" then
            routeQuests[questID] = true
        end
    end, checkpoint, 1, guide.key, currentStep) do
        wipe(routeQuests)
        if startGuide == guide then break end
        startGuide = guide
    end

    if self:ScanRouteQuests(guide, function(tag, questID)
        if tag == "complete" or tag:find("turnin", 1, true) then
            routeQuests[questID] = true
        end
    end, checkpoint, currentStep) == false then
        return
    end

    return routeQuests
end

function addon.orphans:CanCleanup()
    local guide = addon.currentGuide
    if addon.player.hardcore or not guide or not guide.key or guide.empty then return false end
    return not (guide.group and strlower(guide.group):find("prep"))
end

function addon.orphans:IsOrphaned(questID)
    return self.questIDs[questID] == true
        and self:CanCleanup()
        and self.routeGuide == addon.currentGuide
        and self.routeStep == addon.GetGuideProgress()
        and self.routeLevel == UnitLevel("player")
end

function addon.orphans:GetQuests(checkpoint, guide, step, playerLevel)
    local orphans = {}
    wipe(self.questIDs)

    if not self:CanCleanup() then return orphans end

    local routeQuests = self:GetRouteQuests(guide, step, checkpoint)
    if not routeQuests then return end

    local title, level, isHeader, questID

    for index = 1, GetNumQuests() do
        title, level, _, isHeader, _, _, _, questID = GetQuestLogTitle(index)
        if not isHeader
            and not addon.IsSecretValue(questID)
            and questID
            and questID > 0
            and not routeQuests[questID]
            and not addon.IsQuestComplete(questID, index)
        then
            orphans[#orphans + 1] = {
                questLogTitleText = title,
                level = level,
                questID = questID,
                questLogIndex = index
            }
            self.questIDs[questID] = true
        end
    end

    self.routeGuide, self.routeStep, self.routeLevel = guide, step, playerLevel
    return orphans
end

function addon.orphans:AbandonQuest(questID, index)
    if InCombatLockdown() then return end

    if C_QuestLog.SetSelectedQuest then
        if C_QuestLog.CanAbandonQuest and not C_QuestLog.CanAbandonQuest(questID) then return end
        if C_QuestLog.IsOnQuest and not C_QuestLog.IsOnQuest(questID) then return end
        C_QuestLog.SetSelectedQuest(questID)
    else
        if not index or select(8, GetQuestLogTitle(index)) ~= questID then
            index = addon.GetLogIndexForQuestID(questID)
            if not index or select(8, GetQuestLogTitle(index)) ~= questID then return end
        end
        _G.SelectQuestLogEntry(index)
    end

    SetAbandonQuest()
    AbandonQuest()
end

function addon.orphans:WarnBeforeAbandon()
    local guide = addon.currentGuide
    if not guide or not guide.key or guide.empty or InCombatLockdown() then return end

    local popup = _G.StaticPopup_FindVisible("ABANDON_QUEST_WITH_ITEMS")
        or _G.StaticPopup_FindVisible("ABANDON_QUEST")
    if not popup then return end

    local message = popup.GetTextFontString and popup:GetTextFontString() or popup.text
    local prompt = message and message:GetText()
    if type(prompt) ~= "string" or addon.IsSecretValue(prompt) then return end

    local questID = GetAbandonQuest()
    if addon.IsSecretValue(questID) then return end

    if type(questID) == "string" then
        local title, selectedID
        if C_QuestLog.GetSelectedQuest and C_QuestLog.GetTitleForQuestID then
            selectedID = C_QuestLog.GetSelectedQuest()
            if addon.IsSecretValue(selectedID) or not selectedID or selectedID <= 0 then return end

            title = C_QuestLog.GetTitleForQuestID(selectedID)
        elseif _G.GetQuestLogSelection then
            local index = _G.GetQuestLogSelection()
            if not index or index <= 0 then return end

            title, _, _, _, _, _, _, selectedID = GetQuestLogTitle(index)
        end

        if addon.IsSecretValue(title) or title ~= questID then return end
        questID = selectedID
    end
    if addon.IsSecretValue(questID) or type(questID) ~= "number" or questID <= 0 then return end

    popup:Hide()
    self:Scan(function(this, checkpoint, scanGuide, step)
        return this:ScanRouteQuests(scanGuide, function(tag, id, element)
            if id ~= questID then return end

            if tag ~= "complete" and not tag:find("turnin", 1, true) then return false end
            if not element.skipIfMissing and (tag ~= "complete" or not element.textOnly) then
                return true
            end
        end, checkpoint, step)
    end, function(useGuide, useIndex)
        if useGuide then
            prompt = prompt .. "\n\n" .. format(
                "%s %s - %s",
                addon.icons.error,
                (addon.GetGuideName(useGuide) or useGuide.name):gsub("|", "||"),
                format(L("Step %d"), useIndex)
            )
        end

        addon.comms:ShowConfirmation(
            _G.ABANDON_QUEST_ABBREV,
            prompt,
            _G.ABANDON_QUEST_ABBREV,
            function() self:AbandonQuest(questID) end
        )
    end)
end

function addon.orphans:AbandonQuests(selectedQuests)
    if self.scan or InCombatLockdown() or not next(selectedQuests) then return end

    self:Scan(self.GetQuests, function(orphans)
        if not orphans then return end

        local quest
        for i = #orphans, 1, -1 do
            quest = orphans[i]
            if selectedQuests[quest.questID] then
                self:AbandonQuest(quest.questID, quest.questLogIndex)
            end
        end
    end)
end

function addon.orphans:ShowCleanup()
    if self.window or self.scan or InCombatLockdown() then return end

    self:Scan(self.GetQuests, function(orphans)
        self:ShowCleanupWindow(orphans)
    end)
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
    cancel:SetCallback("OnClick", function() window:Hide() end)

    local list
    if hasOrphans then
        local selectedQuests = {}
        local abandon = AceGUI:Create("RXPV2Button")
        abandon:SetText(_G.ABANDON_QUEST_ABBREV)
        abandon:SetFullWidth(true)
        abandon:SetCallback("OnClick", function()
            window:Hide()
            self:AbandonQuests(selectedQuests)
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
            for _, row in ipairs(list.children) do row:SetChecked(false) end
            clear:SetDisabled(true)
            abandon:SetDisabled(true)
        end)

        local labelWidth = 0
        local row, title, difficultyColor
        for _, quest in ipairs(orphans) do
            selectedQuests[quest.questID] = true

            row = AceGUI:Create("RXPV2GuideConfiguratorOption")
            row:SetFullWidth(true)
            row:SetSetting(selectedQuests, quest.questID, function(questID, checked)
                if not checked then selectedQuests[questID] = nil end
                clear:SetDisabled(not next(selectedQuests))
                abandon:SetDisabled(not next(selectedQuests))
            end)

            title = quest.questLogTitleText or _G.UNKNOWN
            if quest.level then title = format("%s (%s %d)", title, _G.LEVEL, quest.level) end

            difficultyColor = nil
            if GetDifficultyColor and GetQuestDifficulty then
                difficultyColor = GetDifficultyColor(GetQuestDifficulty(quest.questID))
            elseif quest.level and GetQuestDifficultyColor then
                difficultyColor = GetQuestDifficultyColor(quest.level)
            end
            if difficultyColor then
                title = format("|c%s%s|r",
                    addon.settings:RGBToString(difficultyColor.r, difficultyColor.g, difficultyColor.b), title)
            end
            row:SetLabel(title)
            labelWidth = math.max(labelWidth, row:GetLabelWidth())

            row:SetCallback("OnEnter", function(this)
                if addon.EnsureQuestData(quest.questID) then
                    addon.ui.v2.Hyperlink_OnEnter(this.frame, format("quest:%d", quest.questID))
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

    local logoPath = addon.ui.v2:GetTexture("rxp-icon-logo")
    local filter = addon.v2:GetTextureFilter()
    if self.button.logo then
        self.button.logo:SetTexture(logoPath, nil, nil, filter)
    else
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

    if GetAbandonQuest and _G.StaticPopup_FindVisible then
        abandon:HookScript("OnClick", function() self:WarnBeforeAbandon() end)

        PopupAbandonButton = _G.QuestLogPopupDetailFrame and _G.QuestLogPopupDetailFrame.AbandonButton
        if PopupAbandonButton then
            PopupAbandonButton:HookScript("OnClick", function()
                self:WarnBeforeAbandon()
            end)
        end
    end

    self.button = CreateFrame("Button", "RXPQuestLogCleanupButton", parent,
                              parent ~= _G.QuestMapFrame and "UIPanelButtonTemplate" or nil)
    if parent == _G.QuestMapFrame then
        self.button:SetSize(28, 28)
        self.button:RegisterForClicks("LeftButtonUp")
        local logoPath = addon.ui.v2:GetTexture("rxp-icon-logo")
        self.button:SetNormalTexture(logoPath)
        self.button:SetDisabledTexture(logoPath)
        self.button:SetHighlightTexture(addon.ui.v2:GetTexture("configurator-option-hover"), "BLEND")
        for _, logo in ipairs({self.button:GetNormalTexture(), self.button:GetDisabledTexture()}) do
            if logo.SetSnapToPixelGrid and logo.SetTexelSnappingBias then
                logo:SetSnapToPixelGrid(false)
                logo:SetTexelSnappingBias(0)
            end
        end
        self.button:GetDisabledTexture():SetDesaturated(true)

        self.button.rxpTooltipText = L("Cleanup Orphaned Quests")
        self.button:SetScript("OnEnter", addon.ui.v2.Button_OnEnter)
        self.button:SetScript("OnLeave", addon.ui.v2.Button_OnLeave)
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
        self.button:SetScript("OnLeave", addon.ui.v2.Button_OnLeave)
    end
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
