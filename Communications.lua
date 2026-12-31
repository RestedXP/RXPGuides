local _, addon = ...

local _G = _G

local fmt, mrand, smatch, sbyte, tostr = string.format, math.random, string.match, string.byte, tostring

local GetNumGroupMembers, GetTime, pcall = _G.GetNumGroupMembers, _G.GetTime, _G.pcall
local UnitXP, UnitXPMax, UnitName, UnitClassBase = _G.UnitXP, _G.UnitXPMax, _G.UnitName, _G.UnitClassBase
UnitName = addon.GetUnitName

local SendChatMessage = C_ChatInfo and C_ChatInfo.SendChatMessage or _G.SendChatMessage

local L = addon.locale.Get

local AceGUI = LibStub("AceGUI-3.0")

addon.comms = addon:NewModule("Communications", "AceEvent-3.0", "AceComm-3.0", "AceSerializer-3.0")

addon.comms._commPrefix = "RXPGComms"
addon.comms.state = {
    rxpGroupDetected = false,
    updateFound = {guide = false, addon = false},
    group = {leader = nil, members = {}}
}

local function announceLevelUp(message)
    if not message then return end

    if GetNumGroupMembers() > 0 then
        if addon.settings.profile.enableLevelUpAnnounceGroup then SendChatMessage(message, "PARTY", nil) end
    else
        if addon.settings.profile.enableLevelUpAnnounceSolo then SendChatMessage(message, "EMOTE", nil) end
    end

    if addon.settings.profile.enableLevelUpAnnounceGuild and IsInGuild() then SendChatMessage(message, "GUILD", nil) end
end

function addon.comms:Setup()
    local defaults = {profile = {announcements = {}, players = {}}}

    self.db = LibStub("AceDB-3.0"):New("RXPCComms", defaults)
    self.players = self.db.profile.players

    -- These shouldn't trigger at max level, but disabling for optimization
    if addon.player.level < addon.player.maxlevel then
        self:RegisterEvent("CHAT_MSG_COMBAT_XP_GAIN")
        self:RegisterEvent("QUEST_TURNED_IN")
        self:RegisterEvent("PLAYER_LEVEL_UP")
    end

    -- Leave addon or guide version checks even if max level
    self:RegisterEvent("GROUP_FORMED")
    self:RegisterEvent("GROUP_LEFT")
    self:RegisterEvent("GROUP_ROSTER_UPDATE")
    self:RegisterEvent("PLAYER_ENTERING_WORLD")
    self:RegisterEvent("PLAYER_REGEN_ENABLED")

    self:RegisterComm(self._commPrefix)

    -- Update Feedback Report into GuideWindow context menu, load order workaround
    for i, m in ipairs(addon.RXPFrame.bottomMenu) do
        if m.text == L("Give Feedback for step") then
            addon.RXPFrame.bottomMenu[i].func = addon.comms.OpenBugReport
            break
        end
    end

    addon.comms:UpdateDB()
end

function addon.comms:UpdateDB()
    local abs = math.abs
    for _, data in pairs(self.players) do
        if data.timePlayed < 0 then data.timePlayed = abs(data.timePlayed) end

        -- Initial logic didn't calculate XP properly
        -- Only counted the first XP chunk
        if not data.version then
            data.version = 1
            data.xp = 0
        end
    end

    -- self.db.profile.announcements[data.guideName] = {complete = {}, collect = {}}
    for _, kinds in pairs(self.db.profile.announcements) do
        -- .complete[msg] = addon.player.level
        -- .collect[msg] = addon.player.level
        for _, data in pairs(kinds) do
            for msg, level in pairs(data) do if level < addon.player.level - 3 then data[msg] = nil end end
        end
    end
end

function addon.comms:PLAYER_ENTERING_WORLD(_, isInitialLogin, isReloadingUi)
    if not (isInitialLogin or isReloadingUi) then return end

    self:AnnounceSelf("ANNOUNCE")

    addon.comms.grouping:UpdateParty()
    self:AdvertiseCurrentStepOnce()
end

function addon.comms:GROUP_FORMED()
    C_Timer.After(5 + mrand(5), function()
        self:AnnounceSelf("ANNOUNCE")

        addon.comms.grouping:UpdateParty()
        self:AdvertiseCurrentStepOnce()
    end)
end

function addon.comms:GROUP_LEFT()
    self.state.rxpGroupDetected = false

    addon.comms.grouping:UpdateParty()
    self:QueueActiveStepFrameCleanup()
end

function addon.comms:GROUP_ROSTER_UPDATE()
    addon.comms.grouping:UpdateParty()
    self:QueueActiveStepFrameCleanup()

    C_Timer.After(5 + mrand(5), function() self:AdvertiseCurrentStepOnce() end)
end

function addon.comms:QueueActiveStepFrameCleanup()
    self.activeStepFrameCleanupPending = true

    if not InCombatLockdown() then self:ProcessActiveStepFrameCleanup() end
end

function addon.comms:ProcessActiveStepFrameCleanup()
    if not self.activeStepFrameCleanupPending or InCombatLockdown() then return end

    self.activeStepFrameCleanupPending = nil
    addon.v2:HideUnusedActiveStepFrames()
end

function addon.comms:PLAYER_REGEN_ENABLED() self:ProcessActiveStepFrameCleanup() end

function addon.comms:AdvertiseCurrentStepOnce()
    if not (addon.RXPFrame and addon.RXPFrame.activeSteps) then return end
    if not self.grouping:CanBroadcastCurrentStep() then return end

    addon.comms.grouping:BroadcastCurrentStep(addon.v2:EncodePlayerActiveSteps(addon.RXPFrame.activeSteps))
end

function addon.comms:PLAYER_LEVEL_UP(_, level)
    if not addon.settings.profile.enableTracker then
        announceLevelUp(self.BuildNotification(L("I just leveled up to %d"), level))

        return
    end

    local msg, s
    local levelData = addon.tracker.reportData[level - 1]

    if levelData and levelData.timestamp and levelData.timestamp.started and levelData.timestamp.finished then
        s = levelData.timestamp.finished - levelData.timestamp.started

        if not s or s < 0 then return end

        local prettyTime = addon.comms:PrettyPrintTime(s)

        if not prettyTime then return end

        msg = self.BuildNotification(L("I just leveled from %d to %d in %s"), level - 1, level, prettyTime)
        announceLevelUp(msg)
    else
        -- Leave enough time for TIME_PLAYED to return, ish
        C_Timer.After(5, function()
            levelData = addon.tracker.reportData[level - 1]

            if levelData and levelData.timestamp and levelData.timestamp.started and levelData.timestamp.finished then

                s = levelData.timestamp.finished - levelData.timestamp.started

                if s < 0 then return end

                msg = self.BuildNotification(L("I just leveled from %d to %d in %s"), level - 1, level,
                                             addon.comms:PrettyPrintTime(s))
                announceLevelUp(msg)
            elseif addon.settings.profile.debug then
                self.PrettyDebug("Invalid .started or .finished %d", level)
            end
        end)
    end
end

local questXPPrefix = _G.COMBATLOG_XPGAIN_FIRSTPERSON_UNNAMED:sub(0, 5)
function addon.comms:CHAT_MSG_COMBAT_XP_GAIN(_, text, ...)
    if questXPPrefix == text:sub(0, #questXPPrefix) then return end

    local xpGained = tonumber(smatch(text, "%d+"))

    if not xpGained or xpGained <= 0 then return end

    self:TallyGroup(xpGained)
end

function addon.comms:QUEST_TURNED_IN(_, _, xpReward)
    xpReward = tonumber(xpReward)

    if not xpReward or xpReward <= 0 then return end

    self:TallyGroup(xpReward)
end

function addon.comms:TallyGroup(xp)
    if GetNumGroupMembers() < 1 then return end
    if not xp then return end

    local diff = 0
    local now = GetTime()
    if self.state.lastXPGain then diff = now - self.state.lastXPGain end

    self.state.lastXPGain = now

    local name
    for i = 1, GetNumGroupMembers() - 1 do
        name = UnitName("party" .. i)

        if not name then break end

        if self.players[name] then
            self.players[name].xp = xp + (self.players[name].xp or 0)
            -- Only calculate < 5 minutes between XP gains
            if diff < 300 then self.players[name].timePlayed = self.players[name].timePlayed + diff end
        else
            self.players[name] = {xp = xp, timePlayed = 0, class = UnitClassBase("party" .. i)}
        end

    end

end

function addon.comms:AnnounceSelf(command)
    -- TODO call when active guide changes
    local data = {
        command = command,
        player = {
            name = addon.player.name,
            class = addon.player.class,
            level = addon.player.level,
            xpPercentage = floor(100 * UnitXP("player") / UnitXPMax("player"))
        },
        addon = {release = addon.release}
    }

    if addon.currentGuide then data.guide = {name = addon.currentGuide.name, version = addon.currentGuide.version} end

    self:Broadcast(data)
end

function addon.comms:OnCommReceived(prefix, data, _, sender)
    if prefix ~= self._commPrefix or sender == addon.player.name then return end

    if UnitInBattleground("player") ~= nil or GetNumGroupMembers() <= 1 then return end

    local status, obj = self:Deserialize(data)

    if not status or type(obj) ~= "table" or type(obj.command) ~= "string" then return end

    self.state.rxpGroupDetected = true

    if obj.command == 'ANNOUNCE' then
        self:HandleAnnounce(obj)
        self:AnnounceSelf("REPLY")
    elseif obj.command == 'REPLY' then
        self:HandleAnnounce(obj)
        -- Don't respond on REPLY
    elseif obj.command == 'STEP' and type(obj.encodedPayload) == "string" then
        addon.v2.events:Trigger("UpdateActiveSteps", obj.encodedPayload, sender)
    end

end

function addon.comms:IsNewRelease(theirRelease, name)
    -- Treat Development announcements as equal to current
    if theirRelease == 'Development' then
        return false
    elseif addon.release == 'Development' then
        self.PrettyDebug("%s:theirRelease = %s", name, theirRelease)
        return false
    end

    local myMajor, myMinor, myPatch, mySub = smatch(addon.release, "v(%d+)%.(%d+)%.(%d+)(%a?)")

    mySub = mySub and sbyte(mySub) or 0

    local myIntVersion = tonumber(fmt('%d%d%d', myMajor, myMinor, myPatch))

    local theirMajor, theirMinor, theirPatch, theirSub = smatch(theirRelease, "v(%d+)%.(%d+)%.(%d)(%a?)")

    theirSub = theirSub and sbyte(theirSub) or 0

    local theirIntVersion = tonumber(fmt('%d%d%d', theirMajor, theirMinor, theirPatch))

    -- Failed to parse version
    if myIntVersion == 0 or theirIntVersion == 0 then return false end

    -- Sub versioned letter, compare ascii codes
    if myIntVersion == theirIntVersion and mySub < theirSub then return true end

    return myIntVersion < theirIntVersion
end

function addon.comms:HandleAnnounce(data)
    if not self.players[data.player.name] then self.players[data.player.name] = {timePlayed = 0} end

    self.players[data.player.name].class = data.player.class
    self.players[data.player.name].level = data.player.level
    self.players[data.player.name].xpPercentage = data.player.xpPercentage
    self.players[data.player.name].isRxp = true
    self.players[data.player.name].lastSeen = GetTime()

    addon.comms.grouping:UpdateParty()
    self:AdvertiseCurrentStepOnce()

    if not addon.settings.profile.checkVersions then return end

    if not self.state.updateFound.addon and self:IsNewRelease(data.addon.release, data.player.name) then

        self.state.updateFound.addon = true

        self.PrettyPrint(L("There's a new addon version (%s) available"), data.addon.release)
    end

    if not self.state.updateFound.guide and addon.currentGuide and data.guide and addon.currentGuide.name ==
        data.guide.name and addon.currentGuide.version and data.guide.version and addon.currentGuide.version <
        data.guide.version then

        self.state.updateFound.guide = true

        self.PrettyPrint(L("There's a new version (%s) available for %s"), data.guide.version, data.guide.name)
    end
end

function addon.comms:Broadcast(data)
    if UnitInBattleground("player") ~= nil or GetNumGroupMembers() <= 1 then return end

    local sz = self:Serialize(data)
    self:SendCommMessage(self._commPrefix, sz, "PARTY")
end

function addon.comms:AnnounceStepEvent(event, data)
    -- Only send branded messages if in an RXP party
    if not self.state.rxpGroupDetected and not addon.settings.profile.alwaysSendBranded then return end

    if addon.IsInInstance() then return end

    -- Probably step replay, shush
    -- currentStep == 1 is probably spam from rapid replay
    if addon.GetGuideProgress() == 1 or GetTime() - addon.lastStepUpdate < 1 then return end

    if not self.db.profile.announcements[data.guideName] then
        self.db.profile.announcements[data.guideName] = {complete = {}, collect = {}}
    end

    local guideAnnouncements = self.db.profile.announcements[data.guideName]
    local msg

    if event == '.complete' then
        -- Don't handle announcements if Questie loaded
        if _G.Questie and not addon.settings.profile.ignoreQuestieConflicts then return end

        -- "Completed %s"
        msg = self.BuildNotification(_G.ACHIEVEMENT_META_COMPLETED_DATE, data.completionText)

        -- Replay of guide, don't spam
        if guideAnnouncements.complete[msg] then return end

        if addon.settings.profile.enableCompleteStepAnnouncements and GetNumGroupMembers() > 0 then
            SendChatMessage(msg, "PARTY", nil)
        elseif addon.settings.profile.debug then
            self.PrettyDebug(msg)
        end

        guideAnnouncements.complete[msg] = addon.player.level

    elseif event == '.collect' then
        -- Don't handle announcements if Questie loaded
        if _G.Questie and not addon.settings.profile.ignoreQuestieConflicts then return end

        msg = self.BuildNotification(L("%s %s"), _G.COLLECTED, data.completionText)

        -- Replay of guide, don't spam
        if guideAnnouncements.collect[msg] then return end

        if addon.settings.profile.enableCollectStepAnnouncements and GetNumGroupMembers() > 0 then
            SendChatMessage(msg, "PARTY", nil)
        elseif addon.settings.profile.debug then
            self.PrettyDebug(msg)
        end

        guideAnnouncements.collect[msg] = addon.player.level

    elseif event == '.fly' then
        if not data.duration or data.duration <= 0 then return end

        -- Questie doesn't announce flight-time, so okay to send this out
        msg = self.BuildNotification(L("Flying to %s ETA %s"), RXPCData.flightPaths[data.destination] or '',
                                     addon.comms:PrettyPrintTime(data.duration))

        if addon.settings.profile.enableFlyStepAnnouncements and GetNumGroupMembers() > 0 then
            SendChatMessage(msg, "PARTY", nil)
        elseif addon.settings.profile.debug then
            self.PrettyDebug(msg)
        end
    else
        error("Unhandled step event announce: (" .. event .. ")")
    end

end

function addon.comms.BuildNotification(msg, ...) return fmt("{rt3} %s: %s", addon.title, fmt(msg, ...)) end

function addon.comms.PrettyPrint(msg, ...)
    if not msg then return end

    print(fmt("%s: %s", addon.title, fmt(msg, ...)))
end

function addon.comms.PrettyAnnounce(channel, msg, ...)
    if not msg then return end

    SendChatMessage(fmt("%s: %s", addon.title, fmt(msg, ...)), channel, nil)
end

addon.comms.debugThrottle = {}
function addon.comms.PrettyDebug(msg, ...)
    if not msg then return end
    if not addon.settings.profile.debug then return end

    msg = fmt(msg, ...)

    local now = GetTime()

    if not addon.comms.debugThrottle[msg] then
        addon.comms.debugThrottle[msg] = {last = now, throttled = false}
        print(fmt("%s (Debug): %s", addon.title, msg))

        return
    end

    local dt = addon.comms.debugThrottle[msg]

    local diff = now - dt.last

    if diff < 5 then
        if not dt.throttled then
            print(fmt("%s (Debug): ... %s", addon.title, msg))
            dt.throttled = true
        end

        return
    else
        dt.throttled = false
    end
    dt.last = now

    print(fmt("%s (Debug): %s", addon.title, msg))
end

function addon.comms.CreateWindow(title, width, height, includeVersion)
    local window = AceGUI:Create("RXPV2CommsWindow")
    window:SetTitle(includeVersion == true and fmt("%s - Version %s", title, addon.release) or title)
    window:SetWidth(width or 360)
    window:SetHeight(height or 200)

    return window
end

local function addDiscordFooter(frame, url)
    url = url or "https://discord.gg/RestedXP"

    local discordLink = AceGUI:Create("RXPV2CommsText")
    discordLink:SetText(fmt("%s: |c%s%s|r", L("Join Discord"), addon.guideTextColors["RXP_WARN_"], url))
    discordLink:SetWidth(200)

    local copyLinkButton = AceGUI:Create("RXPV2Button")
    copyLinkButton:SetText(L("Copy Link"))
    copyLinkButton:SetWidth(110)
    copyLinkButton:SetHeight(24)
    copyLinkButton:SetPrimary(true)
    copyLinkButton:SetCallback("OnClick", function() addon.comms.OpenLink(url) end)

    frame:AddChild(discordLink)
    frame:AddChild(copyLinkButton)

    copyLinkButton.frame:ClearAllPoints()
    copyLinkButton.frame:SetPoint("LEFT", discordLink.frame, "RIGHT", 16, 0)
    discordLink.frame:ClearAllPoints()
    discordLink.frame:SetPoint("BOTTOMLEFT", frame.content, "BOTTOMLEFT", 8, 6)
end

function addon.comms.OpenLink(url)
    if type(url) ~= "string" or url == "" then return end

    if not addon.v2:IsEnabled() then
        if not _G.StaticPopupDialogs["RXP_Link"] then
            _G.StaticPopupDialogs["RXP_Link"] = {
                text = L("Press Ctrl+C to copy the URL to your clipboard"),
                hasEditBox = 1,
                button1 = _G.OKAY,
                OnShow = function(popup)
                    if addon.url then
                        local box = _G[popup:GetName() .. "EditBox"]
                        if box then
                            box:SetWidth(275)
                            box:SetText(addon.url)
                            box:HighlightText()
                            box:SetFocus()
                        end
                    end
                end,
                EditBoxOnEscapePressed = function(editBox) editBox:GetParent():Hide() end,
                timeout = 0,
                whileDead = 1,
                hideOnEscape = 1
            }
        end

        addon.url = url
        _G.StaticPopup_Show("RXP_Link")
        addon.url = nil
        return
    end

    local f = addon.comms.CreateWindow(L("Copy Link"), 250, 80)
    f:SetLayout("RXPV2CommsWindow")
    f:EnableResize(false)
    f.title:SetPoint("TOPLEFT", f.frame, "TOPLEFT", 10, -1)

    local staticPopup = _G.StaticPopup1
    f.frame:ClearAllPoints()
    if staticPopup then
        f.frame:SetPoint("TOP", staticPopup, "TOP")
    else
        f.frame:SetPoint("TOP", UIParent, "TOP", 0, -135)
    end

    local linkBox = AceGUI:Create("RXPV2LinkBox")
    linkBox:SetLabel(L("Press Ctrl+C to copy the URL to your clipboard"))
    linkBox:SetURL(url)
    linkBox:SetCallback("OnEnterPressed", function() f:Hide() end)
    f:AddChild(linkBox)
    linkBox.frame:ClearAllPoints()
    linkBox.frame:SetPoint("TOPLEFT", f.content, "TOPLEFT")
    linkBox:SetWidth(f.content:GetWidth() - 6)

    f:SetCallback("OnClose", function(widget) widget:Release() end)
    f:DoLayout()
    f:Show()
    linkBox:SetFocus()
    linkBox:HighlightText()
end

function addon.comms.OpenBugReport(stepNumber)
    -- Came from dropdown menu
    if type(stepNumber) == "table" and stepNumber.arg1 then stepNumber = stepNumber.arg1 end

    local character = fmt("%s / %s / level %d (%.2f%%)", addon.player.race, addon.player.class, addon.player.level,
                          UnitXP("player") / UnitXPMax("player") * 100)

    local position = C_Map.GetPlayerMapPosition(C_Map.GetBestMapForUnit("player") or -1, "player")
    local zone = fmt("%s / %s / %.2f,%.2f", GetRealZoneText(), GetSubZoneText(), position and position.x * 100 or -1,
                     position and position.y * 100 or -1)

    local guide = "Inactive"

    if addon.currentGuide and addon.currentGuide.key then
        guide = fmt("%s v%d (%s)", addon.currentGuide.key, tonumber(addon.currentGuide.version) or 0,
                    (addon.currentGuide.guideId) or 'N/A')
    end

    stepNumber = stepNumber or addon.GetGuideProgress()
    local stepData = ""
    if addon.currentGuide and addon.currentGuide.steps and stepNumber then
        local step = addon.currentGuide.steps[stepNumber]
        if type(step) == "table" then
            local stepId = step.stepId or 0
            stepData = fmt("%s\nStep ID: %.0f\n", stepData, stepId)
            if step.elements then
                for s, e in pairs(step.elements) do
                    stepData = fmt("%s\nStep %d:%d", stepData, stepNumber, s)
                    if e.title then stepData = fmt("%s\n  title = %s", stepData, e.title) end

                    if e.text then stepData = fmt("%s\n  text = %s", stepData, e.text) end

                    if e.tag then stepData = fmt("%s\n  tag = %s", stepData, e.tag) end

                    if e.questId then stepData = fmt("%s\n  questId = %s", stepData, e.questId) end

                    if e.questIds and type(e.questIds) == "table" then
                        for _, id in pairs(e.questIds) do
                            stepData = fmt("%s\n  questId = %s", stepData, id)
                        end
                    end

                    if e.x and e.y then
                        stepData = fmt("%s\n  goto = %.2f / %.2f (%d/%d,%.4f,%.4f)", stepData, e.x, e.y, e.zone or 0,
                                       e.instance, e.wx, e.wy)
                    end

                    if e.targets then
                        stepData = fmt("%s\n  targets = %s", stepData, strjoin(', ', unpack(e.targets)))
                    end

                    if e.unitscan then
                        stepData = fmt("%s\n  unitscan = %s", stepData, strjoin(', ', unpack(e.unitscan)))
                    end

                    if e.completed then stepData = fmt("%s\n  completed = True", stepData) end
                end
            else
                stepData = fmt("%s\nNo active step elements", stepData, step)
            end
        elseif type(step) == "string" then
            stepData = fmt("%s\n%s", stepData, step)
        end

    else
        stepData = "N/A"
    end

    local af = addon.arrowFrame
    local sameContinent = 'N/A'

    if af.element and af.element.instance then
        local _, _, instance = LibStub("HereBeDragons-2.0"):GetPlayerWorldPosition()
        sameContinent = tostr(af.element.instance == instance)
    end

    local arrowData = af and fmt(
                          "  Shown: %s\n  Hidden by step: %s\n  Disabled: %s\n  Distance: %s\n  Same Continent: %s(%d)\n  Zone: %s\n  Coordinates (w): wy (%.02f) wx (%.02f); zy (%.03f) zx (%.03f)",
                          tostr(af:IsShown()), tostr(addon.hideArrow), tostr(addon.settings.profile.disableArrow),
                          af.distance or -1, sameContinent, af.element and af.element.instance or 0, af.element and af.element.zone or 'N/A',
                          af.element and af.element.wy or 0, af.element and af.element.wx or 0,
                          af.element and af.element.y or 0, af.element and af.element.x or 0) or 'N/A'

    local addonErrors = "\n"
    for _, entry in pairs(addon.settings.routingOptions) do
        local value = addon.settings.profile[entry]
        local str = tostring(value)
        if type(value) == "table" then
            for k, v in pairs(value) do
                local substr = tostring(v)
                if substr then addonErrors = addonErrors .. k .. ":" .. substr .. ", " end
            end
        elseif value ~= nil and str then
            addonErrors = addonErrors .. entry .. ":" .. str .. ", "
        end
    end
    if next(addon.errors) then addonErrors = "\nAddon Errors:\n" end

    for tag, list in pairs(addon.errors) do
        addonErrors = addonErrors .. tostring(tag) .. ':\n'
        for error, count in pairs(list) do addonErrors = fmt("%s(%d) %s\n", addonErrors, count, error) end
    end
    local errorFlags = ""
    if addon.lastEvent then errorFlags = "\nError Flags: " .. addon.lastCall .. addon.lastEvent end
    local content = fmt([[%s



%s
```
Character: %s
Zone: %s
Guide: %s
Addon: %s
XP Rate: %.1f
Locale: %s
Client Version: %s
BNet: %s

Current Step data
%s

Arrow data
%s
%s%s
```
]], L("Describe your issue:"), L("Do not edit below this line"), character or "Error", zone or "Error",
                        guide and guide:gsub("|", "||") or "Error", addon.release, addon.settings.profile.xprate,
                        GetLocale(), select(1, GetBuildInfo()), select(2, BNGetInfo()) ~= nil and "Online" or "Offline",
                        stepData, arrowData, addonErrors, errorFlags)

    local f = addon.comms.CreateWindow(L("RestedXP Feedback Form"), 480, 260)
    f:SetLayout("RXPV2CommsWindow")
    f:EnableResize(false)
    local theme = addon.v2:GetTheme()

    local editbox = AceGUI:Create("RXPV2CommsEditBox")
    editbox.label:SetFont(theme.font, 10, "")
    editbox.editBox:SetFont(theme.font, 10, "")
    editbox:SetLabel(L("Join our Discord, enter #bug-report and learn how to submit a bug-report."))
    editbox:SetText(content)
    f:AddChild(editbox)
    editbox.frame:ClearAllPoints()
    editbox.frame:SetPoint("TOPLEFT", f.content, "TOPLEFT", 8, -6)
    editbox:SetWidth(f.content:GetWidth() - 16)
    editbox:SetHeight(f.content:GetHeight() - 38)
    addDiscordFooter(f)

    f:SetCallback("OnClose", function(widget) widget:Release() end)
    f:DoLayout()
    f:Show()
end

function addon.comms.OpenBrandedExport(title, description, content, width, height, acceptCallback, copyUrl,
                                      includeVersion)
    local f = addon.comms.CreateWindow(copyUrl and title or fmt("RestedXP: %s", title), width or 360, height or 100,
                                       includeVersion)
    if copyUrl and not acceptCallback then
        f:SetLayout("RXPV2CommsWindow")
        f:EnableResize(false)
    else
        f:SetLayout("Fill")
    end

    local editbox = AceGUI:Create("RXPV2CommsEditBox")
    editbox:SetLabel(description)
    editbox:SetText(content)

    if acceptCallback then
        editbox:SetSubmitButton(L("Import"))
        editbox:SetCallback("OnEnterPressed", function(_, _, text)
            local success = pcall(acceptCallback, text)
            if success then editbox:SetText("") end
            return success
        end)
    else
        editbox:SetReadOnly(true)
    end
    f:AddChild(editbox)

    local frameWidth = math.ceil(max(width or 0, f.title:GetStringWidth() + 30,
                                     editbox.label:GetStringWidth() + 16))

    f:SetWidth(frameWidth)
    f:SetHeight(height or 100)

    if copyUrl and not acceptCallback then
        editbox.frame:ClearAllPoints()
        editbox.frame:SetPoint("TOPLEFT", f.content, "TOPLEFT", 8, -6)
        editbox:SetWidth(f.content:GetWidth() - 16)
        editbox:SetHeight(f.content:GetHeight() - 38)
        addDiscordFooter(f, copyUrl)
    else
        addon.SetResizeBounds(f.frame, frameWidth, height or 20)
    end

    f:SetCallback("OnClose", function() f:Release() end)

    f:DoLayout()
    f:Show()
end

function addon.comms.OpenSupport()
    local f = addon.comms.CreateWindow(L("RestedXP Info & Support"), 410)
    f:SetLayout("RXPV2CommsWindow")
    f:EnableResize(false)

    local content = AceGUI:Create("SimpleGroup")
    content:SetLayout("Table")
    content:SetUserData("table", {columns = {1}, spaceV = 10})
    content:SetWidth(f.content:GetWidth() - 16)
    f:AddChild(content)
    content.frame:SetPoint("TOPLEFT", f.content, "TOPLEFT", 8, -6)

    local function addSection(title, description)
        local section = AceGUI:Create("SimpleGroup")
        section:SetLayout("Table")
        section:SetUserData("table", {columns = {1}, spaceV = 4})
        section:SetWidth(content.frame:GetWidth())
        section:SetFullWidth(true)

        local heading = AceGUI:Create("RXPV2CommsText")
        heading:SetWidth(section.frame:GetWidth())
        heading:SetFontSize(10)
        heading:SetText(title)
        heading:SetFullWidth(true)

        local paragraph = AceGUI:Create("RXPV2CommsText")
        paragraph:SetWidth(section.frame:GetWidth())
        paragraph:SetText(description)
        paragraph:SetFullWidth(true)
        paragraph.frame:SetAlpha(0.72)

        section:AddChildren(heading, paragraph)
        content:AddChild(section)
    end

    addSection(L("Welcome to RestedXP"),
               L("The RestedXP Addon is your fastest way to level in World of Warcraft and works with every expansion. Follow optimized routes built by top players and enjoy a smoother, faster leveling experience from start to finish."))
    addSection(L("Need help?"),
               L("If you need assistance with our addon or guides, please contact us. For quick help, visit our Discord server and use the “Ask a Question” channel in our support category. You can also find our contact details there."))
    addSection(L("Report a bug"),
               L("Help us improve our addon and guides! If you find a bug, please report it in our Discord under the support category. The bug report channel contains instructions on how to submit a report. Your feedback helps us improve your experience."))

    -- Leave room for the header, content inset, and Discord footer.
    f:SetHeight(f.frame:GetHeight() - f.content:GetHeight() + content.frame:GetHeight() + 40)
    addDiscordFooter(f)

    f:SetCallback("OnClose", function(widget) widget:Release() end)
    f:Show()
end

function addon.comms:PrettyPrintTime(s)
    if not s or s <= 0 then return end

    local days = floor(s / 24 / 60 / 60)
    s = mod(s, 24 * 60 * 60)

    local hours = floor(s / 60 / 60)
    s = mod(s, 60 * 60)

    local minutes = floor(s / 60)
    s = mod(s, 60)

    local formattedString
    if days > 0 then
        formattedString = fmt("%d %s %d %s %d %s %d %s", days, days == 1 and L('day') or L('days'), hours,
                              hours == 1 and L('hour') or L('hours'), minutes,
                              minutes == 1 and L('minute') or L('minutes'), s, s == 1 and L('second') or L('seconds'))
    elseif hours > 0 then
        formattedString = fmt("%d %s %d %s %d %s", hours, hours == 1 and L('hour') or L('hours'), minutes,
                              minutes == 1 and L('minute') or L('minutes'), s, s == 1 and L('second') or L('seconds'))
    elseif minutes > 0 then
        formattedString = fmt("%d %s %d %s", minutes, minutes == 1 and L('minute') or L('minutes'), s,
                              s == 1 and L('second') or L('seconds'))
    else
        formattedString = fmt("%d %s", s, s == 1 and L('second') or L('seconds')) -- Big gratz for leveling in under a minute
    end

    return formattedString
end

function addon.comms:ShowConfirmation(title, prompt, confirmText, onConfirm, options)
    if self.confirmation then self.confirmation:Hide() end

    local popup = AceGUI:Create("RXPV2Popup")
    self.confirmation = popup
    popup:SetWidth(options and options.width or 480)
    popup:SetHeight(220)
    popup:SetTitle(title, options and options.titleColor)
    popup:SetMessage(prompt)

    if options and options.list then
        popup:SetUserData("owner", options.owner)
        popup:SetList(options.list)
    elseif options and options.autoHeight then
        popup:SetHeight(math.max(126, math.ceil(popup.message:GetStringHeight()) + 70))
    end

    local confirmButton = options and options.confirmRight and 2 or 1
    local cancelButton = confirmButton == 1 and 2 or 1
    popup:SetButton(confirmButton, confirmText, function()
        popup:Hide()
        onConfirm()
    end)
    popup:SetButton(cancelButton, _G.CANCEL, function() popup:Hide() end)
    popup:SetCallback("OnClose", function(this)
        self.confirmation = nil
        this:Release()
    end)

    if options and options.anchor then
        popup.frame:ClearAllPoints()
        popup.frame:SetPoint("TOP", options.anchor, "TOP")
    end

    popup:Show()
end

function addon.comms:ConfirmChoice(lookup, prompt, confirmCallback, payload)

    StaticPopupDialogs[lookup] = {
        text = prompt,
        button1 = _G.YES,
        button2 = _G.NO,
        OnAccept = function() if confirmCallback then confirmCallback(payload) end end,
        timeout = 0,
        whileDead = 1,
        hideOnEscape = 1,
        showAlert = 1
    }

    _G.StaticPopup_Show(lookup)
end

function addon.comms:PopupNotification(lookup, prompt)

    StaticPopupDialogs[lookup] = {
        text = prompt,
        button1 = _G.OKAY,
        timeout = 0,
        whileDead = 1,
        hideOnEscape = 1,
        showAlert = 1
    }

    _G.StaticPopup_Show(lookup)
end

addon.comms.grouping = {}
function addon.comms.grouping:GetPartyLeader()
    if _G.IsInRaid() or not _G.IsInGroup() then return end
    if _G.UnitIsGroupLeader("player") then return UnitName("player"), "player" end

    local partyId
    for i = 1, _G.MAX_PARTY_MEMBERS do
        partyId = "party" .. i
        if _G.UnitIsGroupLeader(partyId) then return UnitName(partyId), partyId end
    end
end

function addon.comms.grouping:ShareQuest(questId)
    if not addon.settings.profile.shareQuests or InCombatLockdown() then return end

    if GetNumGroupMembers() <= 1 or UnitInBattleground("player") ~= nil then return end

    local questLogIndex, isPushable = addon.GetLogIndexForQuestID(questId)

    -- Do not announce shared quests, too verbose and bloated.
    -- Will let end-user announce when they accept a shared quest
    if not isPushable then return end

    if not questLogIndex then
        addon.comms.PrettyDebug("Quest ID not in quest log", questId)
        return
    end

    -- Only required for Classic
    if _G.SelectQuestLogEntry then _G.SelectQuestLogEntry(questLogIndex) end

    return _G.QuestLogPushQuest(questLogIndex)
end

function addon.comms.grouping:UpdateParty()
    local partyLeader = self:GetPartyLeader()

    addon.comms.state.group = {
        leader = partyLeader,
        members = {[addon.player.name] = {partyId = "player", isRxp = true}},
        hasRXP = false
    }

    local name, partyId, isRXP

    -- Load all party data first for hasRXP before setting markerIndex
    for i = 1, GetNumGroupMembers() - 1 do
        partyId = "party" .. i
        name = UnitName(partyId)

        if not name then break end

        isRXP = addon.comms.players[name] and addon.comms.players[name].isRxp
        if isRXP then addon.comms.state.group.hasRXP = true end

        addon.comms.state.group.members[name] = {partyId = partyId, isRxp = isRXP}
    end

    if not addon.comms.state.group.hasRXP then return end

    local markerIndex = 1

    -- Player+party1+party2+party3+party4 is alphabetical ordering including player
    local partyNames = {}

    for playerName, _ in pairs(addon.comms.state.group.members) do tinsert(partyNames, playerName) end

    -- Alphabetically sort player names
    table.sort(partyNames)

    local data
    for _, playerName in ipairs(partyNames) do
        data = addon.comms.state.group.members[playerName]

        if data.isRxp then
            data.markerIndex = markerIndex
            markerIndex = markerIndex + 1
        end
    end
end

local ACTIVE_STEP_BROADCAST_INTERVAL = 0.2

function addon.comms.grouping:CanBroadcastCurrentStep()
    return addon.settings.profile.shareActiveSteps and
               UnitInBattleground("player") == nil and GetNumGroupMembers() > 1
end

function addon.comms.grouping:SendCurrentStep(encodedPayload)
    local data = {command = "STEP", encodedPayload = encodedPayload}

    local serialized = addon.comms:Serialize(data)
    addon.comms:SendCommMessage(addon.comms._commPrefix, serialized, "PARTY", nil, "ALERT")

    self.activeStepBroadcastLast = GetTime()

    return true
end

function addon.comms.grouping:BroadcastCurrentStep(encodedPayload)
    if not self:CanBroadcastCurrentStep() then return end

    local now = GetTime()
    local delay = ACTIVE_STEP_BROADCAST_INTERVAL - (now - (self.activeStepBroadcastLast or 0))

    if delay <= 0 and not self.activeStepBroadcastQueued then return self:SendCurrentStep(encodedPayload) end

    self.activeStepBroadcastPayload = encodedPayload

    if self.activeStepBroadcastQueued then return true end

    self.activeStepBroadcastQueued = true

    C_Timer.After(delay, function()
        local payload = self.activeStepBroadcastPayload

        self.activeStepBroadcastQueued = false
        self.activeStepBroadcastPayload = nil

        if payload then self:BroadcastCurrentStep(payload) end
    end)

    return true
end
