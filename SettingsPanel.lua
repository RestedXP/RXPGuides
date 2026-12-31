local addonName, addon = ...

local _G = _G

local AceConfig = LibStub("AceConfig-3.0")
local AceConfigRegistry = LibStub("AceConfigRegistry-3.0")
local LibDBIcon = LibStub("LibDBIcon-1.0")
local LibDataBroker = LibStub("LibDataBroker-1.1")
local AceConfigDialog = LibStub("AceConfigDialog-3.0")
local EasyMenu = function(...) addon:ShowMenu(...) end

local IsAddOnLoaded = C_AddOns and C_AddOns.IsAddOnLoaded or _G.IsAddOnLoaded
local GetNumAddOns =  C_AddOns and C_AddOns.GetNumAddOns or _G.GetNumAddOns
local GetAddOnInfo = C_AddOns and C_AddOns.GetAddOnInfo or _G.GetAddOnInfo


local fmt, tostr, next, GetTime = string.format, tostring, next, GetTime

local INV_HEIRLOOM = _G.Enum.ItemQuality.Heirloom
-- local gameVersion = select(4, GetBuildInfo())

-- Unitscan functionality broken on mop, retail, and classic
local unitscanEnabled = false -- gameVersion >= 11508 and gameVersion < 50000

--Backward compatibility
if _G.ShouldShowTargetFrame then
    unitscanEnabled = false
elseif (tonumber(select(3,_G.GetBuildInfo()):match("%d+$")) or 0) < 2025 then
    unitscanEnabled = true
end

addon.unitscanEnabled = unitscanEnabled

local incompatibleAddons = {}
local settingsDB
local loadedProfileKey

-- Alias addon.locale.Get
local L = addon.locale.Get

addon.settings = addon:NewModule("Settings", "AceConsole-3.0")
if not addon.settings.gui then addon.settings.gui = {} end
addon.settings.enabledBetaFeatures = {
    ["Standby Mode"] = "Pause guide processing when addon is hidden.",
}

local function copy(t)
    local out = {}
    for i,v in pairs(t) do
        if type(v) == "table" then
            out[i] = copy(v)
        else
            out[i] = v
        end
    end
    return out
end
addon.settings.copy = copy

function addon.settings.OpenSettings(panelName)

    if _G.InCombatLockdown() then
        addon.settingsPanelAfterCombat = panelName or true

        return
    end

    if panelName then
        local optionsName = fmt("%s/%s", addon.RXPOptions.name, panelName)
        local status = AceConfigDialog:GetStatusTable(optionsName)
        status.height = 565
        AceConfigDialog:Open(optionsName)

        local frame = AceConfigDialog.OpenFrames and
                          AceConfigDialog.OpenFrames[optionsName]
        if frame and frame:IsShown() then return end
    elseif not _G.C_SettingsUtil then
        _G.InterfaceOptionsFrame_OpenToCategory(addon.RXPOptions)
        _G.InterfaceOptionsFrame_OpenToCategory(addon.RXPOptions)
        return
    end

    local category = _G.Settings.GetCategory(addon.RXPOptions.name)

    if category:HasSubcategories() then category.expanded = true end

    _G.Settings.OpenToCategory(category.ID)
end

function addon.settings.CloseSettings()
    AceConfigDialog:CloseAll()

    if _G.InterfaceOptionsFrame and _G.InterfaceOptionsFrame:IsShown() then
        _G.InterfaceOptionsFrame:Hide()
    end

    if _G.SettingsPanel and _G.SettingsPanel:IsShown() then
        _G.SettingsPanel:Hide()
    end
end

function addon.settings.ChatCommand(input)
    if not input then addon.settings.OpenSettings() end

    input = input:trim()
    if input == "import" then
        addon.guideImporter:Open()
    elseif input == "debug" then
        addon.settings.profile.debug = not addon.settings.profile.debug
    elseif input == "splits" then
        addon.tracker.splits:Toggle()
    elseif input == "show" or input == "hide" or input == "toggle" then
        addon.settings.ToggleActive()
    elseif input == "bug" or input == "feedback" then
        addon.comms.OpenBugReport()
    elseif input == "preview" then
        addon.settings:EnableFramePreviews()
    elseif input == "help" then
        addon.comms.PrettyPrint(_G.HELP .. "\n" ..
                                    addon.help[L"What are command the line options?"])
    else
        addon.settings.OpenSettings()
    end
end

local settingsDBDefaults = {
    profile = {
        enableTracker = true,
        enableLevelUpAnnounceSolo = false,
        enableLevelUpAnnounceGroup = false,
        enableFlyStepAnnouncements = true,
        alwaysSendBranded = true,
        checkVersions = true,
        enableLevelingReportInspections = true,
        showLevelSplitsHistory = true,
        levelSplitsHistory = 10,
        levelSplitsFontSize = 11,
        levelSplitsOpacity = 0.9,
        levelSplitsScale = 1,
        compareNextLevelSplit = true,
        compareTotalTimeSplit = true,
        enableMinimapButton = true,
        enableWorldMapButton = true,
        minimap = {minimapPos = 146},

        --
        enableQuestAutomation = true,
        enableFPAutomation = true,
        enableBindAutomation = true,
        enableGossipAutomation = true,
        showUnusedGuides = true,
        anchorOrientation = "top",
        chromieTime = "auto",
        allowDeathSkips = true,
        preserveWorldBuffs = true,
        enableXpStepSkipping = true,
        enableAutomaticXpRate = true,
        showFlightTimers = true,
        useMeters = false,

        -- Sliders
        arrowScale = 1,
        arrowText = 9,
        windowScale = 1,
        numMapPins = 7,
        worldMapPinScale = 1,
        vendorTreasurePinScale = 0.8,
        distanceBetweenPins = 1,
        worldMapPinBackgroundOpacity = 0.35,
        batchSize = 6,
        updateFrequency = 75,
        phase = 6,
        xprate = 1,
        guideFontSize = 9,
        activeItemsScale = 1,

        showEnabled = true,

        -- Targeting
        enableTargetAutomation = true,
        enableMaxNameplateDistance = true,
        enableTargetMacro = true,
        notifyOnTargetUpdates = true,

        --- Marking
        enableFriendlyTargeting = true,
        enableTargetMarking = true,
        enableEnemyTargeting = true,
        enableEnemyMarking = true,
        enableMobMarking = true,
        enableNonLeadMarking = true,

        --- UnitScan
        enableTargetFrame = true,
        showTargetingOnProximity = unitscanEnabled,
        soundOnFind = 3175,
        soundOnFindChannel = 'Master',
        scanForRares = true,
        notifyOnRares = true,
        activeTargetScale = 1,

        enableAddonIncompatibilityCheck = true,
        enableVendorTreasure = true,
        enableActiveItemUpgrades = true,
        enableInventoryManager = true,
        enableBankAutomation = true,
        showGuideItemTooltips = true,

        -- Themes
        activeTheme = 'RXP Blue',
        customTheme = addon.customThemeBase,
        enableThemeLiveReload = true,

        -- Text colors
        textEnemyColor = addon.guideTextColors.default['RXP_ENEMY_'],
        textFriendlyColor = addon.guideTextColors.default['RXP_FRIENDLY_'],
        textLootColor = addon.guideTextColors.default['RXP_LOOT_'],
        textWarnColor = addon.guideTextColors.default['RXP_WARN_'],
        textPickColor = addon.guideTextColors.default['RXP_PICK_'],
        textBuyColor = addon.guideTextColors.default['RXP_BUY_'],

        -- Talents
        enableTalentGuides = true,
        previewTalents = true,
        hightlightTalentPlan = true,
        upcomingTalentCount = 5,
        talentsV2WindowScale = 1.2,

        enableTips = true,
        enableItemUpgrades = true,
        enableItemUpgradesAH = true,
        enableDrowningWarning = true,
        enableDrowningWarningSound = true,
        drowningThreshold = 0.2,
        enableDrowningScreenFlash = true,
        enableQuestChoiceRecommendation = true,
        enableQuestChoiceGoldRecommendation = true,

        enableEmergencyActions = true,
        emergencyThreshold = 0.2,
        enableEmergencyIconAnimations = true,

        preLoadData = false,

        dungeons = {},

        framePositions = {},
        frameSizes = {},
        questPrio = {},
        questPrioIndex = {},

        -- Grouping
        shareQuests = false,

        -- Grouping/V2
        activePartyStepsV2WindowScale = 1.0,
        activePartyStepsV2AutoSize = true,
        shareActiveSteps = true,
        enableV2ActivePartyStepsFrame = true,

        -- V2 UI
        enableV2Interface = false,
        enableV2MenuTheme = true,
        activeStepsV2RenderQuestName = true,
    }
}

function addon.settings:InitializeDatabase()
    -- New character settings format
    -- Only set defaults for enabled = true
    if type(RXPData.defaultProfile) ~= "table" or not RXPData.defaultProfile.profile then
        RXPData.defaultProfile = false
    end
    if not addon.player.beta and addon.game ~= "FOREVER" then
        RXPCData.localDB = nil
    end

    settingsDB = LibStub("AceDB-3.0"):New("RXPSettings", RXPData.defaultProfile or RXPCData.localDB or settingsDBDefaults)

    settingsDB.RegisterCallback(self, "OnProfileChanged", "RefreshProfile")
    settingsDB.RegisterCallback(self, "OnProfileCopied", "CopyProfile")
    settingsDB.RegisterCallback(self, "OnProfileReset", "ResetProfile")
    self.profile = settingsDB.profile
    self:UpdateLocaleProfileDefaults()
    loadedProfileKey = settingsDB.keys.profile
    if addon.GetQuestDBDefaults then
        addon.GetQuestDBDefaults()
    end
end

addon.settings.GetSettingsDB = function()
    return settingsDB:GetCurrentProfile()
end

function addon.settings:SaveLocalProfile()
    if not addon.saveSettingsLocally then return end

    self:SaveFramePositions()
    RXPCData.localDB = {profile = self.copy(self.profile)}
end

function addon.settings:UpdateLocaleProfileDefaults()
    if addon.game ~= "FOREVER" then return end

    for key, default in pairs(settingsDBDefaults.profile) do
        if self.profile[key] == nil then
            self.profile[key] = type(default) == "table" and copy(default) or default
        end
    end
end

function addon.settings:InitializeSettings()
    self:CreateAceOptionsPanel()
    self:MigrateLegacySettings()
    self:MigrateProfile()
    self:LoadTextColors()

    self:RegisterChatCommand("rxp", self.ChatCommand)
    self:RegisterChatCommand("rxpg", self.ChatCommand)
    self:RegisterChatCommand("rxpguides", self.ChatCommand)
end

function addon.settings:IsStepListShown()
    local frameHeight = self.profile and self.profile.frameHeight

    return frameHeight == nil or frameHeight >= 35
end

function addon.settings:SetStepListShown(value)
    if addon.currentGuide and addon.currentGuide.hidewindow then return end

    addon.RXPFrame:SetHeight(value and addon.height or 10)
    self.profile.frameHeight = value and addon.height or 10
    addon.updateBottomFrame = true

    if addon.v2:IsEnabled() then addon.v2:UpdateGuideWindow(value) end
end

function addon.settings:SetHideCompletedSteps(value)
    self.profile.hideCompletedSteps = value
    addon.RXPFrame.ScrollFrame.ScrollBar:SetValue(0)

    if addon.v2:IsEnabled() then
        addon.v2:UpdateGuideWindow()

        local window = addon.v2:GetGuideWindow()

        if window then
            if value then
                local scroll = window.guideSteps.scroll
                scroll.scrollbar:SetValue(0)
                scroll:SetScroll(0)
            else
                window.guideSteps:ScrollToActive()
            end
        end
    end
end

function addon.settings:MigrateLegacySettings()
    if not RXPData or not RXPCData then return end

    local d = addon.settings.profile.debug
    local db = addon.settings.profile
    local pp = addon.comms.PrettyPrint
    local function n(t, v)
        if d then pp(fmt(L"Migrating %s = %s", t, tostr(v))) end
    end

    db.minimap.show = nil

    if RXPData.disableQuestAutomation ~= nil then
        n("disableQuestAutomation", RXPData.disableQuestAutomation)
        db.enableQuestAutomation = not RXPData.disableQuestAutomation
        RXPData.disableQuestAutomation = nil
    end

    if RXPData.disableTrainerAutomation ~= nil then
        n("disableTrainerAutomation", RXPData.disableTrainerAutomation)
        db.enableTrainerAutomation = not RXPData.disableTrainerAutomation
        RXPData.disableTrainerAutomation = nil
    end

    if RXPData.disableFPAutomation ~= nil then
        n("disableFPAutomation", RXPData.disableFPAutomation)
        db.enableFPAutomation = not RXPData.disableFPAutomation
        RXPData.disableFPAutomation = nil
    end

    if RXPData.hideMiniMapPins ~= nil then
        n("hideMiniMapPins", RXPData.hideMiniMapPins)
        db.hideMiniMapPins = RXPData.hideMiniMapPins
        RXPData.hideMiniMapPins = nil
    end

    if RXPData.hideUnusedGuides ~= nil then
        n("hideUnusedGuides", RXPData.hideUnusedGuides)
        db.showUnusedGuides = not RXPData.hideUnusedGuides
        RXPData.hideUnusedGuides = nil
    end


    if RXPCData.disableArrow ~= nil then
        n("disableArrow", RXPCData.disableArrow)
        db.disableArrow = RXPCData.disableArrow
        RXPCData.disableArrow = nil
    end

    if RXPCData.disableItemWindow ~= nil then
        n("disableItemWindow", RXPCData.disableItemWindow)
        db.disableItemWindow = RXPCData.disableItemWindow
        RXPCData.disableItemWindow = nil
    end

    if RXPCData.hideWindow ~= nil then
        n("hideWindow", RXPCData.hideWindow)
        db.hideGuideWindow = RXPCData.hideWindow
        RXPCData.hideWindow = nil
    end

    if RXPData.lockFrames ~= nil then
        n("lockFrames", RXPData.lockFrames)
        db.lockFrames = RXPData.lockFrames
        RXPData.lockFrames = nil
    end

    if RXPCData.frameHeight ~= nil then
        n("frameHeight", RXPCData.frameHeight)
        db.frameHeight = RXPCData.frameHeight
        RXPCData.frameHeight = nil
    end

    if RXPData.mapCircle ~= nil then
        n("mapCircle", RXPData.mapCircle)
        db.mapCircle = RXPData.mapCircle
        RXPData.mapCircle = nil
    end

    if RXPCData.hardcore ~= nil then
        n("hardcore", RXPCData.hardcore)
        db.hardcore = RXPCData.hardcore
        RXPCData.hardcore = nil
    end

    if RXPCData.northrendLM ~= nil then
        n("northrendLM", RXPCData.northrendLM)
        db.northrendLM = RXPCData.northrendLM
        RXPCData.northrendLM = nil
    end

    if RXPData.arrowSize ~= nil then
        n("arrowSize", RXPData.arrowSize)
        db.arrowScale = RXPData.arrowSize
        RXPData.arrowSize = nil
    end

    if RXPData.arrowText ~= nil then
        n("arrowText", RXPData.arrowText)
        db.arrowText = RXPData.arrowText
        RXPData.arrowText = nil
    end

    if RXPData.windowSize ~= nil then
        n("windowSize", RXPData.windowSize)
        db.windowScale = RXPData.windowSize
        RXPData.windowSize = nil
    end

    if RXPData.numMapPins ~= nil then
        n("numMapPins", RXPData.numMapPins)
        db.numMapPins = RXPData.numMapPins
        RXPData.numMapPins = nil
    end

    if RXPData.worldMapPinScale ~= nil then
        n("worldMapPinScale", RXPData.worldMapPinScale)
        db.worldMapPinScale = RXPData.worldMapPinScale
        RXPData.worldMapPinScale = nil
    end

    if RXPData.distanceBetweenPins ~= nil then
        n("distanceBetweenPins", RXPData.distanceBetweenPins)
        db.distanceBetweenPins = RXPData.distanceBetweenPins
        RXPData.distanceBetweenPins = nil
    end

    if RXPData.worldMapPinBackgroundOpacity ~= nil then
        n("worldMapPinBackgroundOpacity", RXPData.worldMapPinBackgroundOpacity)
        db.worldMapPinBackgroundOpacity = RXPData.worldMapPinBackgroundOpacity
        RXPData.worldMapPinBackgroundOpacity = nil
    end

    if RXPData.anchorOrientation ~= nil then
        n("anchorOrientation", RXPData.anchorOrientation)
        db.anchorOrientation = RXPData.anchorOrientation == 1 and "top" or
                                   "bottom"
        RXPData.anchorOrientation = nil
    end

    if RXPCData.xprate ~= nil then
        n("xprate", RXPCData.xprate)
        db.xprate = RXPCData.xprate
        RXPCData.xprate = nil
    end

    -- As of 11.1.5 TargetUnit now fires ADDON_ACTION_FORBIDDEN at execution, rather than target matches
    -- Also applies to > 1.15.8
    -- Force disable setting, rather than gameVersion everywhere
    if db.showTargetingOnProximity and not unitscanEnabled then
        db.showTargetingOnProximity = false
    end

    if db.showDangerousUnitscan and not unitscanEnabled then
        db.showDangerousUnitscan = false
    end
end

-- Pre 4.5.10 , settings were in RXPCSettings per character
-- Leave RXPCSettings alone for downgrade options
function addon.settings:MigrateProfile()
    -- Fresh install
    if not _G.RXPCSettings or not _G.RXPCSettings.profiles then return end

    local p = _G.RXPSettings.profiles

    -- Lazy copy all character profiles to account
    for profileKey, _ in pairs(_G.RXPCSettings.profileKeys or {}) do
        -- Already migrated a character with current profile name
        if p[profileKey] and p[profileKey].migrated then
            addon.comms.PrettyDebug(
                L"Character profile (%s) already migrated", profileKey)
        else
            p[profileKey] = _G.RXPCSettings.profiles[profileKey]
            p[profileKey].migrated = true
        end
    end
end

local function GetProfileOption(info) return addon.settings.profile[info[#info]] end

local function SetProfileOption(info, value)
    addon.settings.profile[info[#info]] = value
end


if GetLocale() ~= "enUS" then
    addon.locale.AddGenericTranslation("Enable Group Settings",fmt("%s %s", _G.ENABLE, _G.COMMUNITIES_SETTINGS_LABEL))
    addon.locale.AddGenericTranslation("Enable Active Step v2",fmt("%s %s %sv2", _G.ENABLE, _G.ACTIVE_PETS, L("Step ")))
    addon.locale.AddGenericTranslation("Enable Targeting",fmt("%s %s", _G.ENABLE, _G.BINDING_HEADER_TARGETING))
    addon.locale.AddGenericTranslation("Enable Target Markers (Group)",fmt("%s %s (%s)", _G.ENABLE, _G.BINDING_HEADER_RAID_TARGET, _G.GROUP))
    addon.locale.AddGenericTranslation("You are not a group leader. Enable Target Markers",fmt("%s %s %s", _G.ERR_TRAVEL_PASS_NOT_LEADER, _G.ENABLE, _G.BINDING_HEADER_RAID_TARGET))
    addon.locale.AddGenericTranslation("Active Target Frame",fmt("%s %s",_G.ACTIVE_PETS, _G.HELPFRAME_REPORT_PLAYER_EXAMPLE_TARGET_CLICK_LOCATION))
    addon.locale.AddGenericTranslation("Enable Active Target Frame",fmt("%s %s %s", _G.ENABLE, _G.ACTIVE_PETS, _G.HELPFRAME_REPORT_PLAYER_EXAMPLE_TARGET_CLICK_LOCATION))
    addon.locale.AddGenericTranslation("Show Enemy Target",fmt("%s %s %s", _G.SHOW, _G.ENEMY, _G.TARGET))
    addon.locale.AddGenericTranslation("Show Friendly Target",fmt("%s %s %s", _G.SHOW, _G.FRIENDLY, _G.TARGET))
    addon.locale.AddGenericTranslation("Follow Party Leader Target",fmt("%s %s %s", _G.FOLLOW, _G.PARTY_LEADER, _G.TARGET))
    addon.locale.AddGenericTranslation("Show party leader target",fmt("%s %s %s", _G.SHOW, strlower(_G.PARTY_LEADER), strlower(_G.TARGET)))
    addon.locale.AddGenericTranslation("Active Party Step v2",fmt("%s %s %sv2", _G.ACTIVE_PETS, _G.PARTY, L("Step ")))
    addon.locale.AddGenericTranslation("Enable Active Party Step v2",fmt("%s %s %s %sv2", _G.ENABLE, _G.ACTIVE_PETS, _G.PARTY, L("Step ")))
    addon.locale.AddGenericTranslation("Hide Party Background",fmt("%s %s %s", _G.HIDE, _G.PARTY, _G.BACKGROUND))
    addon.locale.AddGenericTranslation("Share Active Step ",fmt("%s %s %s", _G.SHARE_QUEST_ABBREV, _G.ACTIVE_PETS, L("Step ")))
    addon.locale.AddGenericTranslation("Item Upgrade - Max Level",fmt("%s - %s", _G.ITEM_UPGRADE, _G.GUILD_RECRUITMENT_MAXLEVEL))
    addon.locale.AddGenericTranslation("Enable Item Upgrade",fmt("%s %s", _G.ENABLE, _G.ITEM_UPGRADE))
    addon.locale.AddGenericTranslation("Auction Item Search",fmt("%s %s", _G.AUCTION_ITEM, _G.SEARCH))
    addon.locale.AddGenericTranslation("Hide Background",fmt("%s %s", _G.HIDE, _G.BACKGROUND))
end

function addon.settings:CreateAceOptionsPanel()
    local function isNotAdvanced() return not self.profile.enableBetaFeatures end

    local function requiresReload()
        return L("This requires a reload to take effect, continue?")
    end

    local function listBetaFeatures(first)
        if next(addon.settings.enabledBetaFeatures) == nil then
            return first
        end

        local features = fmt('%s\n\n%s:', first , _G.FEATURES_LABEL)

        for feature, desc in pairs(addon.settings.enabledBetaFeatures) do
            features = fmt('%s\n%s\n - %s', features, feature, desc)
        end

        return features
    end

    local optionsWidth = 1.08
    local settingsCache = {}

    local optionsTable = {
        type = "group",
        name = fmt("%s - %s", addon.title, addon.versionText),
        get = GetProfileOption,
        set = SetProfileOption,
        childGroups = "tab",
        args = {
            discordButton = {
                order = 1.0,
                name = L("Join Discord"),
                type = "execute",
                width = "normal",
                func = function() addon.comms.OpenLink("https://discord.gg/restedxp") end
            },
            importGuidesButton = {
                order = 1.05,
                name = L("Import Guides"),
                type = "execute",
                width = "normal",
                func = function()
                    _G.RunNextFrame(function()
                        addon.settings.CloseSettings()
                        addon.guideImporter:Open()
                    end)
                end
            },
            feedbackButton = {
                order = 1.1,
                name = L("Open Feedback Form"),
                type = "execute",
                width = "normal",
                func = function()
                    C_Timer.After(0, function()
                        addon.settings.CloseSettings()
                        addon.comms.OpenBugReport()
                    end)
                end
            },
            splashUI = {
                order = 1.1,
                name = L("Run Guide Configurator"),
                type = "execute",
                width = 1.2,
                hidden = not addon.ui.v2.configurator.IsSupportedClient(),
                func = function()
                    C_Timer.After(0, function()
                        addon.settings.CloseSettings()
                        addon.ui.v2.configurator:Open()
                    end)
                end
            },
            resetGuideProgressTop = {
                name = L("Reset Guide Progress"),
                desc = L("Clear guide progress for current character"),
                type = "execute",
                width = optionsWidth,
                order = 1.3,
                func = addon.ResetGuideProgress,
                confirm = function()
                    return L("Clear guide progress for current character")
                end,
                hidden = addon.player.level > 1,
            },
            generalSettings = {
                type = "group",
                name = _G.GENERAL,
                order = 2,
                args = {
                    showEnabled = {
                        name = L("Show all Enabled Frames"),
                        desc = L("Toggles all addon frames on or off"), -- TODO locale
                        type = "toggle",
                        width = optionsWidth,
                        order = 1.1,
                        set = function(info, value)
                            self.ToggleActive()
                            SetProfileOption(info, value)
                            addon.RXPFrame.GenerateMenuTable()
                        end
                    },
                    lockFrames = {
                        name = L("Lock Frames"),
                        desc =
                            L"Disable dragging/resizing, use alt+left click on the main window to resize it",
                        type = "toggle",
                        width = optionsWidth,
                        order = 1.2
                    },
                    hideInRaid = {
                        name = L("Autohide in Raids"), -- TODO locale
                        desc =
                            L"Automatically hide when in a raid, and unhide when you leave a raid",
                        type = "toggle",
                        width = optionsWidth,
                        order = 1.3,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            if value then
                                addon:RegisterEvent("GROUP_JOINED",
                                                    addon.HideInRaid)
                                addon:RegisterEvent("GROUP_FORMED",
                                                    addon.HideInRaid)
                                addon:RegisterEvent("GROUP_LEFT")

                                -- Check if reloading in raid
                                addon.HideInRaid()
                            else
                                addon:UnregisterEvent("GROUP_JOINED")
                                addon:UnregisterEvent("GROUP_FORMED")
                                addon:UnregisterEvent("GROUP_LEFT")
                            end
                        end
                    },
                    standbyMode = {
                        name = L("Enable Standby Mode"),
                        desc = L("Pause guide processing when addon is hidden."),
                        type = "toggle",
                        width = optionsWidth,
                        order = 1.4,
                        hidden = isNotAdvanced,
                    },
                    featuresHeader = {
                        name = _G.FEATURES_LABEL,
                        type = "header",
                        width = "full",
                        order = 2.0
                    },
                    enableMinimapButton = {
                        name = L("Enable Minimap Button"),
                        desc = L("Add main options menu to minimap"),
                        type = "toggle",
                        width = optionsWidth,
                        order = 2.1,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            if value then
                                LibDBIcon:Show(addonName)
                            else
                                LibDBIcon:Hide(addonName)
                            end
                        end
                    },
                    enableWorldMapButton = {
                        name = L("Enable World Map Button"),
                        desc = L("Add options menu to map"),
                        type = "toggle",
                        width = optionsWidth,
                        order = 2.11,
                        hidden = not (WorldMapFrame and WorldMapFrame.MaximizeMinimizeFrame),
                        set = function(info, value)
                            SetProfileOption(info, value)
                            self:SetupMapButton()
                        end
                    },
                    hideGuideWindow = {
                        name = L("Hide Window"),
                        desc = L("Hides the main window"),
                        type = "toggle",
                        width = optionsWidth,
                        order = 2.2,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.RXPFrame:SetShown(not value)
                            addon.v2.events:Trigger("GuideWindowRefresh", "visibility",
                                                    not value and
                                                        addon.settings.profile.showEnabled ~= false)
                        end
                    },
                    disableArrow = {
                        name = L("Hide waypoint arrow"),
                        type = "toggle",
                        width = optionsWidth,
                        order = 2.3,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.UpdateArrowData()
                        end
                    },
                    disableItemWindow = {
                        name = L("Hide Active Item window"),
                        type = "toggle",
                        width = optionsWidth,
                        order = 2.4,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.UpdateItemFrame()
                        end
                    },
                    enableVendorTreasure = {
                        name = fmt('%s %s', _G.ENABLE, L("Vendor Treasures")),
                        desc =
                            L"Enable embedded Cpt. Stadics' Vendor Treasures",
                        type = "toggle",
                        width = optionsWidth,
                        order = 2.5,
                        hidden = not addon.VendorTreasures
                    },
                    showFlightTimers = {
                        name = L("Show Flight Timers"),
                        type = "toggle",
                        width = optionsWidth,
                        order = 2.6,
                        hidden = not addon.FPDB,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            if not value then
                                addon.HideTimers()
                            else
                                addon.ShowTimers()
                            end
                        end
                    },
                    groupMode = {
                        name = L("Enable Group Settings"),
                        -- desc = "",
                        order = 2.7,
                        type = "toggle", -- type = "execute",
                        width = optionsWidth,
                        -- confirm = requiresReload,
                        -- Leave get as is, only toggle related group settings on
                        set = function(info, value)
                            SetProfileOption(info, value)

                            if not value then return end
                            local p = self.profile

                            p.checkVersions = true
                            p.alwaysSendBranded = true
                            p.showUnusedGuides = true

                            p.shareQuests = true
                            p.shareActiveSteps = true

                            p.enableLevelUpAnnounceGroup = true
                            p.enableFlyStepAnnouncements = true
                            p.enableCollectStepAnnouncements = true
                            p.enableCompleteStepAnnouncements = true
                            p.enableQuestAutomation = true

                            p.autoSellJunk = true
                            p.autoDiscardItems = true

                            p.enableGroupQuests = true
                            p.soloSelfFound = false

                            p.createFollowMacro = true

                            p.enableNonLeadMarking = true

                            --_G.ReloadUI()
                        end
                    },
                    lootSparkle = {
                        name = L("Show Object Sparkles"),
                        type = "toggle",
                        width = optionsWidth,
                        order = 2.8,
                        hidden = addon.game ~= "FOREVER",
                        confirm = requiresReload,
                        set = function(info, value)
                            if value then
                                SetCVar("outlineModeShowLootEffectWhenDisabled", 1)
                                SetCVar("graphicsOutlineMode", 0)
                                SetCVar("OutlineEngineMode", 0)
                                SetCVar("raidGraphicsOutlineMode", 0)
                                SetCVar("RAIDOutlineEngineMode", 0)
                                addon.settings.profile.lootSparkle = true
                            else
                                local default = _G.GetCVarDefault or C_CVar.GetCVarDefault
                                SetCVar("outlineModeShowLootEffectWhenDisabled", default("outlineModeShowLootEffectWhenDisabled"))
                                SetCVar("graphicsOutlineMode", default("graphicsOutlineMode"))
                                SetCVar("OutlineEngineMode", default("OutlineEngineMode"))
                                SetCVar("raidGraphicsOutlineMode", default("raidGraphicsOutlineMode"))
                                SetCVar("RAIDOutlineEngineMode", default("RAIDOutlineEngineMode"))
                                addon.settings.profile.lootSparkle = false
                            end
                        end,
                        get = function()
                            local enabled = GetCVarBool("outlineModeShowLootEffectWhenDisabled") and
                                            not GetCVarBool("graphicsOutlineMode") and
                                            not GetCVarBool("OutlineEngineMode") and
                                            not GetCVarBool("raidGraphicsOutlineMode") and
                                            not GetCVarBool("RAIDOutlineEngineMode")
                            if enabled then
                                addon.settings.profile.lootSparkle = true
                            end
                            return enabled
                        end
                    },
                    automationHeader = {
                        name = L("Automation"), -- TODO locale
                        type = "header",
                        width = "full",
                        order = 4.0
                    },
                    enableQuestAutomation = {
                        name = L("Quest auto accept/turn in"),
                        desc =
                            L"Holding the Control key modifier also toggles the quest auto accept feature on and off",
                        type = "toggle",
                        width = optionsWidth,
                        order = 4.1
                    },
                    enableTrainerAutomation = {
                        name = L("Trainer automation"),
                        desc =
                            L"Allows the guide to buy useful leveling spells automatically",
                        type = "toggle",
                        width = optionsWidth,
                        order = 4.4
                    },
                    enableFPAutomation = {
                        name = L("Flight Path automation"),
                        desc =
                            L"Allows the guide to automatically fly you to your destination",
                        type = "toggle",
                        width = optionsWidth,
                        order = 4.5
                    },
                    enableBindAutomation = {
                        name = L("Innkeeper Bind automation"), -- TODO locale
                        desc =
                            L"Allows the guide to automatically set your home at an Innkeeper",
                        type = "toggle",
                        width = optionsWidth,
                        order = 4.6
                    },
                    enableGossipAutomation = {
                        name = L("Skip Gossip"), -- TODO locale
                        desc =
                            L"Allows the guide to automatically skip gossip for NPCs",
                        type = "toggle",
                        width = optionsWidth,
                        order = 4.7
                    },
                    enableQuestChoiceRecommendation = {
                        name = L("Quest Reward Recommendation"),
                        desc = L("Automatically chooses the best calculated quest reward"),
                        type = "toggle",
                        width = optionsWidth * 1.5,
                        order = 4.8
                    },
                    enableQuestChoiceGoldRecommendation = {
                        name = L("Quest Sellable Recommendation"),
                        desc = L("Displays the best sellable quest reward"),
                        type = "toggle",
                        width = optionsWidth * 1.5,
                        order = 4.9,
                        hidden = addon.gameVersion > 40000
                    },
                    v2UIHeader = {
                        name = L("Interface Version 2"),
                        type = "header",
                        width = "full",
                        order = 5.0,
                    },
                    enableV2Interface = {
                        name = L("Enable V2 Interface"),
                        desc = L("Replace the legacy guide window with the V2 interface"),
                        type = "toggle",
                        width = optionsWidth,
                        order = 5.1,
                        confirm = requiresReload,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            _G.ReloadUI()
                        end,
                    },
                    activeStepsV2RenderQuestName = {
                        name = L("Display Quest Link"),
                        desc = L("Display quest tooltips on steps"),
                        type = "toggle",
                        width = optionsWidth * 1.5,
                        order = 5.2,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.v2:UpdateActiveStepTheme()
                        end,
                        disabled = function()
                            return not addon.v2:IsEnabled()
                        end
                    },
                    enableV2MenuTheme = {
                        name = L("Theme Menus"),
                        desc = L("Apply the V2 style to RestedXP menus"),
                        type = "toggle",
                        width = optionsWidth,
                        order = 5.3,
                        disabled = function()
                            return not addon.v2:IsEnabled()
                        end
                    },
                    inventoryHeader = {
                        name = _G.INVENTORY_TOOLTIP,
                        type = "header",
                        width = "full",
                        order = 6.1,
                    },
                    enableBankAutomation = {
                        name = L("Enable Bank Automation"),
                        desc = L("Allow bank deposit and withdrawl automation"),
                        type = "toggle",
                        width = optionsWidth * 1.5,
                        order = 6.110,
                    },
                    showGuideItemTooltips = {
                        name = L("Enable Guide Item Tooltips"),
                        desc = L("Show which guides use an item"),
                        type = "toggle",
                        width = optionsWidth * 1.5,
                        order = 6.111,
                    },
                    enableActiveItemUpgrades = {
                        name = L("Enable Active Item Upgrades"),
                        desc = L("Show available upgrades in Active Items"),
                        type = "toggle",
                        width = optionsWidth * 1.5,
                        order = 6.119,
                        hidden = function()
                            return not addon.itemUpgrades
                        end,
                        disabled = function()
                            return not self.profile.enableTips or addon.player.level == addon.player.maxlevel
                        end,
                        confirm = requiresReload,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            _G.ReloadUI()
                        end
                    },
                    enableInventoryManager = {
                        name = L("Enable Inventory Manager"),
                        type = "toggle",
                        width = optionsWidth * 3,
                        order = 6.120,
                        disabled = not (addon.inventoryManager and addon.inventoryManager.bagManager and addon.inventoryManager.bagManager:IsAvailable()),
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.inventoryManager:Setup()
                        end
                    },
                    showJunkIcon = {
                        name = L("Show junk item indicator"), -- TODO locale
                        desc = L("Any items marked as junk will display a gold coin icon on the top left corner of the item icon within your bags"),
                        type = "toggle",
                        width = optionsWidth * 1.5,
                        order = 6.121,
                        hidden = not (addon.inventoryManager and addon.inventoryManager.bagManager and addon.inventoryManager.bagManager:IsAvailable()),
                        disabled = function()
                            return not self.profile.enableInventoryManager
                        end,
                    },
                    autoDiscardItems = {
                        name = L("Discard junk items if bag is full"), -- TODO locale
                        desc = L("Automatically attempts to discard the cheapest junk item from your bags if your inventory is full"),
                        type = "toggle",
                        width = optionsWidth * 1.5,
                        order = 6.122,
                        hidden = not (addon.inventoryManager and addon.inventoryManager.bagManager and addon.inventoryManager.bagManager:IsAvailable()),
                        disabled = function()
                            return not self.profile.enableInventoryManager
                        end,
                    },
                    rightClickJunk = {
                        name = L("Toggle junk with modified right click"), -- TODO locale
                        desc = L("Allows you to toggle items as junk by clicking on it with CTRL+RightClick or ALT+RightClick"),
                        type = "toggle",
                        width = optionsWidth * 1.5,
                        order = 6.123,
                        hidden = not (addon.inventoryManager and addon.inventoryManager.bagManager and addon.inventoryManager.bagManager:IsAvailable()),
                        disabled = function()
                            return not self.profile.enableInventoryManager or addon.IsGamePadEnabled()
                        end,
                    },
                    rightClickMod = {
                        name = L("Right Click Modifier"), -- TODO locale
                        type = "select",
                        width = optionsWidth*0.6,
                        order = 6.124,
                        get = function()
                            return
                                self.profile.rightClickMod or 1
                        end,
                        disabled = function ()
                            return not self.profile.enableInventoryManager or
                                       not self.profile.rightClickJunk or addon.IsGamePadEnabled()
                        end,
                        values = {
                            [1] = "CTRL",
                            [2] = "ALT",
                            [3] = "CTRL+ALT",
                        },
                        hidden = not (addon.inventoryManager and addon.inventoryManager.bagManager and addon.inventoryManager.bagManager:IsAvailable()),
                    },
                    autoSellJunk = {
                        name = L("Auto Sell Junk"), -- TODO locale
                        desc = L("Automatically sell all gray items and all other items that you set as junk"),
                        type = "toggle",
                        width = optionsWidth * 3,
                        order = 6.125,
                        hidden = not (addon.inventoryManager and addon.inventoryManager.bagManager and addon.inventoryManager.bagManager:IsAvailable()),
                        disabled = function()
                            return not self.profile.enableInventoryManager or addon.IsGamePadEnabled()
                        end,
                    },
                    maxSoulShards = {
                        name = L("Soul Shard Maximum"), -- TODO locale
                        desc = L("Automatically set Soul Shard as junk if you have more than the amount specified"),
                        type = "input",
                        get = function() return tostring(addon.settings.profile.maxSoulShards or 100) end,
                        set = function(_,value)
                            addon.settings.profile.maxSoulShards = tonumber(value) or 100
                        end,
                        pattern = "^%d+$",
                        usage = L"You must input an integer number",
                        width = optionsWidth * 0.7,
                        order = 6.126,
                        hidden = not (addon.inventoryManager and addon.inventoryManager.bagManager and addon.inventoryManager.bagManager:IsAvailable() and addon.player.class == "WARLOCK" and addon.gameVersion < 40000),
                        disabled = function()
                            return not self.profile.enableInventoryManager
                        end,
                    },
                    sellKeybind = {
                        name = L("Delete Cheapest Junk Item Keybind"), -- TODO locale
                        desc = L("Click to set a keybind"),
                        type = "keybinding",
                        width = optionsWidth * 1.25,
                        order = 6.127,
                        hidden = not (addon.inventoryManager and addon.inventoryManager.bagManager and addon.inventoryManager.bagManager:IsAvailable()),
                        disabled = function()
                            return not self.profile.enableInventoryManager or addon.IsGamePadEnabled()
                        end,
                        get = function()
                            return addon.inventoryManager:GetSellKeybind()
                        end,
                        set = function(_, key)
                            addon.inventoryManager:SetSellKeybind(key)
                        end
                    },
                    resetDiscardItems = {
                        name = L("Reset Junk List"),
                        desc = L("Click to reset the discard list for this character"),
                        order = 6.128,
                        type = "execute",
                        width = optionsWidth,
                        func = function()
                            addon.inventoryManager:ResetJunk()
                        end,
                        confirm = function()
                            return L("This action will unmark all junk items.\nAre you sure?")
                        end,
                        hidden = not (addon.inventoryManager and addon.inventoryManager.bagManager and addon.inventoryManager.bagManager:IsAvailable()),
                        disabled = function()
                            return not self.profile.enableInventoryManager or
                                       not next(RXPCData.discardPile or {})
                        end,
                    },
                    talentsHeader = {
                        name = function()
                            if addon.talents and addon.talents:IsSupported() then
                                return _G.TALENTS
                            else
                                return fmt("%s - %s", _G.TALENTS,
                                           _G.ADDON_NOT_AVAILABLE)
                            end
                        end,
                        type = "header",
                        width = "full",
                        order = 7.0,
                        hidden = function()
                            return addon.gameVersion >= 50000 or (addon.game == "FOREVER" and isNotAdvanced())
                        end,
                    },
                    enableTalentGuides = {
                        name = L("Enable Talents Guides"), -- TODO locale
                        desc = L("Enable Talents Guides"),
                        type = "toggle",
                        width = optionsWidth,
                        order = 7.2,
                        disabled = function()
                            return not (addon.talents and
                                       addon.talents:IsSupported())
                        end,
                        hidden = function()
                            return addon.gameVersion >= 50000 or (addon.game == "FOREVER" and isNotAdvanced())
                        end,
                        confirm = requiresReload,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            _G.ReloadUI()
                        end
                    },
                    previewTalents = {
                        name = L("Enable Talent Previews"), -- TODO locale
                        desc = L("Enable Talent Previews"),
                        type = "toggle",
                        width = optionsWidth * 2,
                        order = 7.3,
                        disabled = function()
                            return not (addon.talents and
                                       addon.settings.profile.enableTalentGuides and
                                       addon.talents:IsSupported())
                        end,
                        hidden = addon.gameVersion < 30000 or addon.gameVersion >= 50000
                    },
                    hightlightTalentPlan = {
                        name = L("Enable Talent Plan"), -- TODO locale
                        desc = L("Highlight or list levels for each talent"),
                        type = "toggle",
                        width = optionsWidth,
                        order = 7.5,
                        disabled = function()
                            return not (addon.talents and
                                       addon.settings.profile.enableTalentGuides and
                                       addon.talents:IsSupported())
                        end,
                        hidden = function()
                            return (addon.talents and addon.talents.v2) or addon.gameVersion >= 50000
                        end
                    },
                    upcomingTalentCount = {
                        name = L("Talent Plan Number"), -- TODO locale
                        desc = L("Sets maximum number of talents to layout"),
                        type = "range",
                        width = optionsWidth,
                        order = 7.6,
                        min = 1,
                        max = addon.talents and addon.talents.maxLevel or 1,
                        step = 1,
                        disabled = function()
                            return not (addon.talents and
                                       addon.settings.profile.enableTalentGuides and
                                       addon.settings.profile.hightlightTalentPlan and
                                       addon.talents:IsSupported())
                        end,
                        hidden = function()
                            return (addon.talents and addon.talents.v2) or addon.gameVersion >= 50000
                        end
                    },
                    talentsV2WindowScale = {
                        name = L("Window Scale"),
                        type = "range",
                        width = optionsWidth,
                        order = 7.7,
                        min = 0.5,
                        max = 2,
                        step = 0.05,
                        isPercent = true,
                        hidden = function()
                            return not (addon.talents and addon.talents.v2) or
                                   (addon.game == "FOREVER" and isNotAdvanced())
                        end,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.ui.v2.talents:SetScale(value)
                        end
                    }
                }
            },
            guideRoutingSettings = {
                type = "group",
                name = L("Guide Routing"),
                order = 3,
                args = {
                    abandonOrphanedQuests = {
                        name = L("Cleanup Orphaned Quests"),
                        desc = L("Cleanup obsolete or leftover quests"),
                        order = 0.1,
                        type = "execute",
                        width = optionsWidth * 1.5,
                        hidden = function()
                            return addon.player.hardcore
                        end,
                        func = function() addon.orphans:ShowCleanup() end
                    },
                    experienceHeader = {
                        name = _G.POWER_TYPE_EXPERIENCE,
                        type = "header",
                        width = "full",
                        order = 1.0
                    },
                    enableAutomaticXpRate = {
                        name = function()
                            if addon.game == "CLASSIC" then
                                return L("Detect Season")
                            else
                                return L("Detect Rate")
                            end
                        end,
                        desc = function()
                            if addon.game == "CLASSIC" then
                                return L("Auto detects seasonal buffs and adjust the routes accordingly")
                            else
                                return L("Checks for heirlooms and experience buffs")
                            end
                        end,
                        type = "toggle",
                        width = optionsWidth,
                        order = 1.1,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            if value then
                                self:DetectXPRate()
                            end
                        end
                    },
                    xprate = {
                        name = L("Experience rates"),
                        desc =
                            L"Adjusts the guide routes to match increased xp rate bonuses",
                        type = "range",
                        width = optionsWidth,
                        order = 1.2,
                        min = 1,
                        max = addon.game == "RETAIL" and 5 or 2,
                        step = 0.05,
                        isPercent = true,
                        confirm = function()
                            return
                                       L"Notice: Changing experience rates beyond 1x may cause some chapters to become hidden and certain steps may automatically skip as you out level them" -- TODO locale
                        end,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.ReloadGuide()
                            addon.RXPFrame.GenerateMenuTable()
                        end,
                        hidden = addon.game == "CLASSIC",
                        disabled = function()
                            return addon.settings.profile.enableAutomaticXpRate
                        end
                    },
                    enableXpStepSkipping = {
                        name = L("Skip overleveled steps"),
                        desc = L("Skip steps you're overleveled for"),
                        type = "toggle",
                        width = optionsWidth * 2,
                        order = 1.3,
                        confirm = function()
                            return
                                       L"Warning: Changing this setting mid-guide may cause quest pre-requisite failures.\nGuides were optimized for experience, disabling this option will result in a disjointed guide steps." -- TODO locale
                        end,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            if value then
                                self:DetectXPRate()
                            end
                        end
                    },
                    enableGroupQuests = {
                        name = L("Show Group Quests"),
                        desc = function()
                            local out = L"Guides that support this feature:\n"
                            for guide in pairs(
                                             RXPCData.guideMetaData
                                                 .enableGroupQuests) do
                                out = fmt("%s\n%s", out, guide)
                            end
                            return out
                        end,
                        type = "toggle",
                        width = optionsWidth,
                        order = 1.4,
                        hidden = function()
                            return not next(
                                       RXPCData.guideMetaData.enableGroupQuests)
                        end,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            if value then
                                addon.ReloadGuide()
                            end
                        end
                    },
                    soloSelfFound = {
                        name = L("Solo Self Found Mode"),
                        desc =
                            L"If this option is enabled, it disables all steps involving trading or Auction House",
                        type = "toggle",
                        width = optionsWidth,
                        order = 1.5,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            if value then
                                addon.ReloadGuide()
                            end
                        end
                    },
                    expansionHeader = {
                        name = _G.EXPANSION_FILTER_TEXT,
                        type = "header",
                        width = "full",
                        order = 2
                    },
                    northrendLM = {
                        name = L("Northrend Loremaster"),
                        desc =
                            L"Adjust the routes to include almost every quest in the Northrend zones",
                        type = "toggle",
                        width = optionsWidth,
                        order = 2.1,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.ReloadGuide()
                        end,
                        hidden = addon.game ~= "WOTLK"
                    },
                    loremasterMode = {
                        name = L("Loremaster Mode"),
                        desc =
                            L"Adjust the routes to include more quests",
                        type = "toggle",
                        width = optionsWidth,
                        order = 2.11,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.ReloadGuide()
                        end,
                        hidden = addon.game ~= "CATA" and addon.game ~= "MOP"
                    },
                    chromieTime = {
                        name = L("Show Chromie Time Guides"),
                        desc =
                            L"Enables or disables the chromie time guides. Note that freshly created accounts without a level 60 character cannot access chromie time",
                        type = "select",
                        values = {
                            auto = "Automatic",
                            enabled = "Enabled",
                            disabled = "Disabled"
                        },
                        sorting = {"auto", "enabled", "disabled"},
                        width = optionsWidth,
                        order = 2.2,
                        hidden = WOW_PROJECT_ID ~= WOW_PROJECT_MAINLINE or addon.game == "FOREVER"
                    },
                    phase = {
                        name = L("Content phase"),
                        desc =
                            L"Adjusts the guide routes to match the content phase\nPhase 2: Dire Maul quests\nPhase 3: 100% quest XP (SoM)\nPhase 4: ZG/Silithus quests\nPhase 5: AQ quests\nPhase 6: Eastern Plaguelands quests",
                        type = "range",
                        width = optionsWidth,
                        order = 2.3,
                        min = 1,
                        max = 6,
                        step = 1,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.ReloadGuide()
                            addon.RXPFrame.GenerateMenuTable()
                        end,
                        hidden = addon.game ~= "CLASSIC" or addon.settings.profile.season == 2,
                        disabled = function ()
                            return addon.settings.profile.enableAutomaticXpRate
                        end,
                    },
                    hardcore = {
                        name = L("Hardcore mode"),
                        desc =
                            L"Adjust the leveling routes to the deathless ruleset",
                        type = "toggle",
                        width = optionsWidth,
                        order = 2.4,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon:UpdateTheme()
                        end,
                        hidden = addon.game ~= "CLASSIC"
                    },
                    allowDeathSkips = {
                        name = L("Allow Death Skips"),
                        desc = L("Include steps that use death to travel"),
                        type = "toggle",
                        width = optionsWidth,
                        order = 2.6,
                        hidden = not addon.worldBuffs
                    },
                    preserveWorldBuffs = {
                        name = L("Preserve World Buffs"),
                        desc = L("Skip death skips while you have a world buff"),
                        type = "toggle",
                        width = optionsWidth,
                        order = 2.7,
                        hidden = not addon.worldBuffs
                    },
                    season = {
                        hidden = addon.game ~= "CLASSIC",
                        --[[disabled = function()
                            return addon.settings.profile.enableAutomaticXpRate
                        end,]]
                        name = L("Season"),
                        desc =
                            L"Adjust the leveling routes to the current season",
                        type = "select",
                        values = {[0] = L"None", [1] = L"Season of Mastery", [2] = L"Season of Discovery"},
                        --sorting = {0, 1, 2},
                        width = optionsWidth,
                        order = 2.5,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.ReloadGuide()
                            addon.RXPFrame.GenerateMenuTable()
                        end
                    },
                    multibox = {
                        name = L("Multibox mode"),
                        desc = function()
                            local out =
                                L"Removes sections that require attention from all clients\nGuides that support this feature:"
                            local groups = {}
                            for guide in pairs(
                                             RXPCData.guideMetaData.multibox) do
                                local g = addon.GetGuideTable(guide)
                                if g then
                                    groups[g.group] = groups[g.group] or fmt("\n(%s)",g.group)
                                    groups[g.group] = fmt("%s\n%s",groups[g.group],g.displayname or g.name)
                                end
                            end
                            for _,text in pairs(groups) do
                                out = fmt("%s\n%s", out, text)
                            end
                            return out
                        end,
                        type = "toggle",
                        width = optionsWidth,
                        order = 2.4,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon:UpdateTheme()
                        end,
                        hidden = addon.game ~= "RETAIL" or not next(RXPCData.guideMetaData.multibox)
                    },
                    dungeonsHeader = {
                        name = _G.DUNGEONS,
                        type = "header",
                        width = "full",
                        order = 3.0,
                        hidden = function()
                            return not next(addon.settings.dungeons:GetDungeons())
                        end
                    },
                    dungeonsSetRecommended = {
                        name = L("Select Recommended Dungeons"),
                        desc = L("Factor only the high impact dungeons into the route"),
                        order = 3.1,
                        type = "execute",
                        width = optionsWidth * 1.5,
                        func = function()
                            self.dungeons:SetRecommended()
                        end,
                        hidden = function()
                            return (addon.game == "FOREVER" and not addon.settings.profile.debug) or not next(addon.settings.dungeons:GetDungeons()) or not addon.dungeonStats
                        end
                    },
                    dungeonsSetAll = {
                        name = L("Select all Dungeons"),
                        order = 3.4,
                        type = "execute",
                        width = optionsWidth,
                        func = function()
                            self.dungeons:SetAll()
                            addon.ReloadGuide()
                        end,
                        hidden = function()
                            return not next(addon.settings.dungeons:GetDungeons())
                        end
                    },
                    enabledDungeons = {
                        order = 3.91,
                        type = 'description',
                        -- hidden = function()
                        --     return addon.game ~= "FOREVER"
                        -- end,
                        name = function()
                            local group = addon.currentGuide and addon.currentGuide.group
                            local out = ""
                            local active = {}
                            if group and addon.dungeonOverride[group] then
                                for dungeon,enabled in pairs(addon.dungeonOverride[group]) do
                                    if enabled then
                                        if out == "" then
                                            out = fmt("|cfffcdc00%s - %s|r",L"Enabled Dungeons",group)
                                        end
                                        active[dungeon] = true
                                        local name = addon.GetDungeonName(dungeon)
                                        out = fmt("%s\n%s",out,name)
                                    end
                                end
                                for dungeon,enabled in pairs(addon.settings.profile.dungeons) do
                                    if enabled and not active[dungeon] then
                                        if out == "" then
                                            out = fmt("|cfffcdc00%s - %s|r",L"Enabled Dungeons",group)
                                        end
                                        local name = addon.GetDungeonName(dungeon)
                                        out = fmt("%s\n%s",out,name)
                                    end
                                end
                            end
                            return out
                        end,
                        width = "full"
                    },
                    dungeons = {
                        name = _G.LFG_LIST_SELECT .. ' ' ..  _G.DUNGEONS,
                        desc = function()
                            local out =
                                L"Routes in quests for the selected dungeon\nGuides that support this feature:\n"
                            for guide in pairs(
                                             RXPCData.guideMetaData.dungeonGuides) do
                                out = fmt("%s\n%s", out, guide)
                            end
                            return out
                        end,
                        type = "multiselect",
                        width = optionsWidth,
                        order = 3.9,
                        values = function()
                            return addon.settings.dungeons:GetDungeons()
                        end,
                        get = function(_, key)
                            return addon.settings.profile.dungeons[key]
                        end,
                        set = function(_, key, state)
                            addon.settings.profile.dungeons[key] = state
                            addon.ReloadGuide()
                        end,
                        hidden = function()
                            return not next(addon.settings.dungeons:GetDungeons())
                        end
                    },
                    professions = {
                        hidden = function()
                            return not next(addon.professions)
                        end,
                        --[[disabled = function()
                            return addon.settings.profile.enableAutomaticXpRate
                        end,]]
                        name = L("Professions"),
                        desc = function()
                            local out =
                                L"Level professions along with the guide\nGuides that support this feature:\n"
                            for guide in pairs(
                                             RXPCData.guideMetaData.professionGuides) do
                                out = fmt("%s\n%s", out, guide)
                            end
                            return out
                        end,
                        type = "select",
                        values = addon.GenerateProfessionTable or {},
                        --sorting = {0, 1, 2},
                        width = optionsWidth,
                        order = 9,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.ReloadGuide()
                            addon.RXPFrame.GenerateMenuTable()
                        end,
                    }
                }
            },
            targeting = {
                type = "group",
                name = _G.BINDING_HEADER_TARGETING,
                order = 4,
                args = {
                    enableTargetAutomation = {
                        name = L("Enable Targeting"),
                        -- desc = L("Create Active Targets frame"), -- "Automatically scan nearby targets"
                        type = "toggle",
                        width = unitscanEnabled and optionsWidth or optionsWidth * 3,
                        order = 0,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.targeting:UpdateTargetFrame()
                        end
                    },
                    enableMaxNameplateDistance = {
                        name = L("Maximize Nameplate Distance"),
                        desc = L("Automatically maximize nameplate visibility distance for better target detection (Requires reload)"),
                        type = "toggle",
                        width = optionsWidth,
                        order = 0.1,
                        disabled = function()
                            return not self.profile.enableTargetAutomation
                        end
                    },
                    markersHeader = {
                        name = _G.BINDING_HEADER_RAID_TARGET,
                        type = "header",
                        width = "full",
                        order = 1
                    },
                    enableEnemyMarking = {
                        name = L("Mark Enemy Targets"), -- TODO locale
                        desc = L("Mark special enemy targets with moon"),
                        type = "toggle",
                        width = optionsWidth,
                        order = 1.1,
                        disabled = function()
                            return not self.profile.enableTargetAutomation
                        end
                    },
                    enableMobMarking = {
                        name = L("Mark Enemy Mobs"), -- TODO locale
                        desc = L("Mark enemy mobs with skull, cross, and square"),
                        type = "toggle",
                        width = optionsWidth,
                        order = 1.2,
                        disabled = function()
                            return not self.profile.enableTargetAutomation
                        end
                    },
                    enableTargetMarking = {
                        name = L("Mark Friendly Targets"),
                        desc = L("Mark friendly targets with star, circle, diamond, and triangle"),
                        type = "toggle",
                        width = optionsWidth,
                        order = 1.3,
                        disabled = function()
                            return not self.profile.enableTargetAutomation
                        end
                    },
                    enableNonLeadMarking = {
                        name = L("Enable Target Markers (Group)"),
                        desc = L("You are not a group leader. Enable Target Markers"),
                        type = "toggle",
                        width = optionsWidth * 1.5,
                        order = 1.4,
                        disabled = function()
                            return not self.profile.enableTargetAutomation
                        end
                    },
                    macroHeader = {
                        name = fmt("%s%s", L("Targeting Macro"),
                                   addon.targeting:CanCreateMacro() and '' or
                                       ' - ' .. L("Macro capacity reached")), -- TODO locale
                        type = "header",
                        width = "full",
                        order = 2
                    },
                    enableTargetMacro = {
                        name = L("Create Targeting Macro"), -- TODO locale
                        desc = L("Automatically create a targeting macro"),
                        type = "toggle",
                        width = optionsWidth,
                        order = 2.1,
                        disabled = not addon.targeting:CanCreateMacro()
                    },
                    pingTargetMacro = {
                        name = L("Ping Macro Target"),
                        desc = L("Ping target while solo or party leader"),
                        type = "toggle",
                        width = optionsWidth,
                        order = 2.2,
                        hidden = not (_G.C_Ping and _G.C_Ping.SendMacroPing),
                        disabled = function()
                            return not self.profile.enableTargetMacro
                        end,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.targeting:UpdateMacro()
                        end
                    },
                    notifyOnTargetUpdates = {
                        name = L("Notify on new target"), -- TODO locale
                        desc = L("Notify when a new target is loaded"),
                        type = "toggle",
                        width = optionsWidth,
                        order = 2.3,
                        disabled = not addon.targeting:CanCreateMacro() or
                            not self.profile.enableTargetMacro
                    },
                    createFollowMacro = {
                        name = L("Create Party Leader Macro"),
                        desc = L("Enable follow party leader macro"),
                        type = "toggle",
                        width = optionsWidth * 1.5,
                        order = 2.4,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.targeting:UpdateFollowMacro()
                        end,
                        disabled = not addon.targeting:CanCreateMacro(addon.targeting.followMacroName)
                    },
                    activeTargetsHeader = {
                        name = L("Active Target Frame"),
                        type = "header",
                        width = "full",
                        order = 3
                    },
                    enableTargetFrame = { -- <4.8.26 Formerly enableTargetAutomation
                        name = L("Enable Active Target Frame"),
                        -- desc = L("Create Active Targets frame"), -- "Automatically scan nearby targets"
                        type = "toggle",
                        width = unitscanEnabled and optionsWidth or optionsWidth * 3,
                        order = 3.10,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.targeting:UpdateTargetFrame()
                        end
                    },
                    showTargetingOnProximity = {
                        name = L("Only show when in range"),
                        desc =
                            L"Check if targets are nearby\nWarning: This relies on ADDON_ACTION_FORBIDDEN errors from TargetUnit() to function.",
                        type = "toggle",
                        width = optionsWidth * 2,
                        order = 3.11,
                        confirm = requiresReload,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            _G.ReloadUI()
                        end,
                        disabled = function()
                            return not self.profile.enableTargetFrame
                        end,
                        hidden = not unitscanEnabled
                    },
                    enableEnemyTargeting = {
                        name = L("Show Enemy Target"), -- L("Scan Enemy Targets"), -- TODO locale
                        -- desc = L("Scan for enemy targets"),
                        type = "toggle",
                        width = optionsWidth,
                        order = 3.12,
                        disabled = function()
                            return not self.profile.enableTargetFrame
                        end
                    },
                    enableFriendlyTargeting = {
                        name = L("Show Friendly Target"), -- L("Scan Friendly Targets"),
                        -- desc = L("Scan for friendly targets"),
                        type = "toggle",
                        width = optionsWidth,
                        order = 3.13,
                        disabled = function()
                            return not self.profile.enableTargetFrame
                        end
                    },
                    createFollowTarget = {
                        name = L("Follow Party Leader Target"),
                        desc = L("Show party leader target"),
                        type = "toggle",
                        width = optionsWidth,
                        order = 3.14,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.targeting:UpdateTargetFrame()
                        end,
                        disabled = function()
                            return not self.profile.enableTargetFrame
                        end,
                    },
                    pingActiveEnemyTarget = {
                        name = L("Ping Enemy Target"),
                        desc = L("Ping target while solo or party leader"),
                        type = "toggle",
                        width = optionsWidth,
                        order = 3.15,
                        hidden = not (_G.C_Ping and _G.C_Ping.SendMacroPing),
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.targeting:UpdateTargetFrame()
                        end,
                        disabled = function()
                            return not self.profile.enableTargetFrame or not self.profile.enableEnemyTargeting
                        end
                    },
                    pingActiveFriendlyTarget = {
                        name = L("Ping Friendly Target"),
                        desc = L("Ping target while solo or party leader"),
                        type = "toggle",
                        width = optionsWidth * 1.5,
                        order = 3.16,
                        hidden = not (_G.C_Ping and _G.C_Ping.SendMacroPing),
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.targeting:UpdateTargetFrame()
                        end,
                        disabled = function()
                            return not self.profile.enableTargetFrame or not self.profile.enableFriendlyTargeting
                        end
                    },
                    scanForRares = {
                        name = L("Scan for Nearby Rares"), -- TODO locale
                        desc = L("Checks for nearby rare spawns"),
                        type = "toggle",
                        width = optionsWidth,
                        order = 3.20,
                        disabled = function()
                            return not self.profile.enableTargetAutomation or
                                       not self.profile.showTargetingOnProximity
                        end,
                        hidden = not unitscanEnabled
                    },
                    notifyOnRares = {
                        name = L("Notify on Rares"), -- TODO locale
                        desc = L("Notify when a new rare is found"),
                        type = "toggle",
                        width = optionsWidth * 2,
                        order = 3.21,
                        disabled = function()
                            return not self.profile.enableTargetAutomation or
                                       not self.profile.showTargetingOnProximity or
                                       not self.profile.scanForRares
                        end,
                        hidden = not unitscanEnabled
                    },
                    hideActiveTargetsBackground = {
                        name = L("Hide Targets Background"),
                        desc = L("Make background transparent"),
                        type = "toggle",
                        width = optionsWidth,
                        order = 3.3,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.targeting:UpdateTheme()
                        end,
                        disabled = function()
                            return not self.profile.enableTargetFrame
                        end
                    },
                    activeTargetScale = {
                        name = L("Active Targets Scale"), -- TODO locale
                        desc = L("Scale of the Active Targets frame"),
                        type = "range",
                        width = optionsWidth,
                        order = 3.31,
                        min = 0.8,
                        max = 3,
                        step = 0.05,
                        isPercent = true,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.targeting:SetScale(value)
                        end
                    },
                    resetTargetPosition = {
                        name = L("Reset Window Position"), -- TODO locale
                        order = 3.32,
                        type = "execute",
                        width = optionsWidth,
                        func = function()
                            addon.ResetTargetPosition()
                        end
                    },
                    targetKeybindSpacer = {
                        name = "",
                        type = "description",
                        width = "full",
                        order = 3.33,
                    },

                    alertHeader = {
                        name = _G.COMMUNITIES_NOTIFICATION_SETTINGS,
                        type = "header",
                        width = "full",
                        order = 4,
                        hidden = not unitscanEnabled
                    },
                    flashOnFind = {
                        name = L("Flash Client Icon"), -- TODO locale
                        desc =
                            L"Flashes the game icon on taskbar when enemy target found",
                        type = "toggle",
                        width = optionsWidth,
                        order = 4.1,
                        disabled = function()
                            return not self.profile.enableTargetFrame or
                                       not self.profile.showTargetingOnProximity
                        end,
                        hidden = not unitscanEnabled
                    },
                    enableTargetingFlash = {
                        name = _G.SHOW_FULLSCREEN_STATUS_TEXT,
                        desc =
                            L"Flashes the screen corners when enemy target found",
                        type = "toggle",
                        width = optionsWidth * 2,
                        order = 4.2,
                        disabled = function()
                            return not self.profile.enableTips or
                                       not self.profile.enableDrowningWarning
                        end,
                        hidden = not unitscanEnabled
                    },
                    soundOnFind = {
                        name = L("Play Sound"), -- TODO locale
                        desc = L("Sends sound on enemy target found"),
                        type = "select",
                        width = optionsWidth,
                        order = 4.3,
                        values = {
                            ["none"] = L"none",
                            [3175] = L"Map Ping",
                            [11773] = L"War Drums",
                            [8959] = L"Raid Warning",
                            [5274] = L"Auction Window Open",
                            [17318] = L"LFG Dungeon Ready",
                            [9378] = L"PVP Flag Taken",
                            [8960] = _G.QUEUED_STATUS_READY_CHECK_IN_PROGRESS,
                            [9374] = L"PVP Flag Captured",
                            [9375] = L"PVP Warning",
                            [180461] = L"Fel Reaver"
                        },
                        disabled = function()
                            return not self.profile.enableTargetAutomation or
                                       not self.profile.showTargetingOnProximity
                        end,
                        hidden = not unitscanEnabled
                    },
                    soundOnFindChannel = {
                        name = L("Sound Channel"), -- TODO locale
                        type = "select",
                        width = optionsWidth,
                        order = 4.4,
                        values = {
                            ["Master"] = _G.MASTER,
                            ["Music"] = _G.MUSIC_VOLUME,
                            ["Ambience"] = _G.AMBIENCE_VOLUME,
                            ["Dialog"] = _G.DIALOG_VOLUME
                        },
                        disabled = function()
                            return not self.profile.enableTargetAutomation or
                                       not self.profile.showTargetingOnProximity or
                                       self.profile.soundOnFind == "none"
                        end,
                        hidden = not unitscanEnabled
                    },
                    testSoundOnFind = {
                        name = _G.EVENTTRACE_BUTTON_PLAY,
                        order = 4.5,
                        type = 'execute',
                        disabled = function()
                            return self.profile.soundOnFind == "none"
                        end,
                        func = function()
                            PlaySound(self.profile.soundOnFind,
                                      self.profile.soundOnFindChannel)
                        end,
                        hidden = not unitscanEnabled
                    }
                }
            },
            levelTrackerFeatures = {
                type = "group",
                name = L("Leveling Tracker"),
                order = 5,
                args = {
                    enableTracker = {
                        name = L("Enable Leveling Tracker"),
                        type = "toggle",
                        width = "full",
                        order = 1,
                        confirm = requiresReload,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            _G.ReloadUI()
                        end
                    },
                    enableLevelingReportInspections = {
                        name = L("Enable Leveling Report Inspections") ..
                            L(" (Beta)"),
                        desc =
                            L"Send or receive inspection requests for other Leveling Reports",
                        type = "toggle",
                        width = "full",
                        order = 1.1,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.tracker:SetupInspections()
                        end,
                        disabled = function()
                            return not addon.settings.profile.enableTracker
                        end,
                        hidden = isNotAdvanced
                    },
                    splitsOptionsHeader = {
                        name = L("Level Splits"),
                        type = "header",
                        width = "full",
                        order = 2
                    },
                    enablelevelSplits = {
                        name = L("Enable Level Splits"),
                        type = "toggle",
                        width = optionsWidth,
                        order = 2.1,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.tracker.splits:SetShown(value)
                        end,
                        disabled = function()
                            return not self.profile.enableTracker
                        end
                    },
                    compareNextLevelSplit = {
                        name = L("Compare Next Level"),
                        desc = L("When comparing, show next level's time"),
                        type = "toggle",
                        width = optionsWidth,
                        order = 2.2,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.tracker.splits:Update("full")
                        end,
                        disabled = function()
                            return not self.profile.enableTracker or not self.profile.enablelevelSplits
                        end
                    },
                    compareTotalTimeSplit = {
                        name = L("Show Total Time Split"),
                        desc = L("When comparing, show total time difference"),
                        type = "toggle",
                        width = optionsWidth,
                        order = 2.3,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.tracker.splits:Update("full")
                        end,
                        disabled = function()
                            return not addon.settings.profile.enableTracker or
                                       not self.profile.enablelevelSplits
                        end
                    },
                    hideSplitsBackground = {
                        name = L("Hide Splits Background"),
                        desc = L("Make background transparent"),
                        type = "toggle",
                        width = optionsWidth,
                        order = 2.4,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.tracker:UpdateTheme()
                        end,
                        disabled = function()
                            return not self.profile.enableTracker or
                                       not self.profile.enablelevelSplits
                        end
                    },
                    showLevelSplitsHistory = {
                        name = L("Show History"),
                        desc = L("Show historical level splits"),
                        type = "toggle",
                        width = optionsWidth,
                        order = 2.5,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.tracker.splits:Update("full", true)
                        end,
                        disabled = function()
                            return not self.profile.enableTracker or
                                       not self.profile.enablelevelSplits
                        end
                    },
                    levelSplitsHistory = {
                        name = L("Level Splits History"),
                        desc = L("Historical levels to show"),
                        type = "range",
                        width = optionsWidth,
                        order = 2.6,
                        min = 1,
                        max = GetMaxPlayerLevel(),
                        step = 1,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.tracker.splits:Update("full")
                        end,
                        disabled = function()
                            return not self.profile.enableTracker or
                                       not self.profile.enablelevelSplits or
                                       not self.profile.showLevelSplitsHistory
                        end
                    },
                    levelSplitsFontSize = {
                        name = L("Level Splits Font Size"),
                        type = "range",
                        width = optionsWidth,
                        order = 2.7,
                        min = 9,
                        max = 17, -- Formatting gets wonky >=18
                        step = 1,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.tracker.splits:Update("full")
                        end,
                        disabled = function()
                            return not self.profile.enableTracker or
                                       not self.profile.enablelevelSplits
                        end
                    },
                    levelSplitsOpacity = {
                        name = L("Level Splits Opacity"),
                        desc =
                            L"Lower number to make Level Splits more transparent",
                        type = "range",
                        width = optionsWidth,
                        order = 2.8,
                        min = 0.1,
                        max = 1,
                        step = 0.1,
                        isPercent = true,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.tracker.splits:Update("full")
                        end,
                        disabled = function()
                            return not self.profile.enableTracker or
                                       not self.profile.enablelevelSplits
                        end
                    },
                    levelSplitsScale = {
                        name = L("Level Splits Scale"),
                        desc = L("Scale of the Level Splits frame"),
                        type = "range",
                        width = optionsWidth,
                        order = 2.9,
                        min = 0.5,
                        max = 2,
                        step = 0.05,
                        isPercent = true,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.tracker.splits:SetScale(value)
                        end,
                        disabled = function()
                            return not self.profile.enableTracker or
                                       not self.profile.enablelevelSplits
                        end
                    },
                    levelSplitsComparisonToDelete = {
                        name = L("Saved Comparisons"),
                        desc = L("Select a saved comparison to delete"),
                        type = "select",
                        width = optionsWidth,
                        order = 3.0,
                        get = function() return settingsCache.selectedSplitsComparison end,
                        set = function(_, value)
                            settingsCache.selectedSplitsComparison = value
                        end,
                        values = function()
                            local comparisons = {}
                            for key, comparison in pairs(addon.db.profile.reports.splits) do
                                if key ~= addon.tracker.reportKey then
                                    comparisons[key] = addon.tracker.splits:FormatReportTitle(key, comparison.title)
                                end
                            end
                            return comparisons
                        end
                    },
                    deleteLevelSplitsComparison = {
                        name = L("Delete"),
                        desc = L("Delete the selected saved comparison"),
                        type = "execute",
                        width = optionsWidth,
                        order = 3.1,
                        confirm = function()
                            local comparison = addon.db.profile.reports.splits[settingsCache.selectedSplitsComparison]
                            if comparison then
                                return fmt("%s %s?", L("Delete"),
                                           addon.tracker.splits:FormatReportTitle(
                                               settingsCache.selectedSplitsComparison, comparison.title))
                            end
                        end,
                        func = function()
                            local comparisonKey = settingsCache.selectedSplitsComparison
                            local comparisons = addon.db.profile.reports.splits
                            if not comparisonKey or comparisonKey == addon.tracker.reportKey or
                                not comparisons[comparisonKey] then
                                return
                            end

                            comparisons[comparisonKey] = nil
                            if addon.tracker.splits.comparisonKey == comparisonKey then
                                addon.tracker.splits.comparisonKey = nil
                                addon.tracker.splits:Update("full")
                            end
                            AceConfigRegistry:NotifyChange(addon.title)
                        end,
                        disabled = function()
                            local comparisonKey = settingsCache.selectedSplitsComparison
                            return not comparisonKey or comparisonKey == addon.tracker.reportKey or
                                       not addon.db.profile.reports.splits[comparisonKey]
                        end
                    }
                }
            },
            communications = {
                type = "group",
                name = L("Communications"),
                order = 6,
                args = {
                    checkVersions = {
                        name = L("Enable Addon Version Checks"),
                        desc = L("Advertises and compares addon versions with all RXP users in party"),
                        type = "toggle",
                        width = optionsWidth * 1.5,
                        order = 1
                    },
                    commsLevelUpOptionsHeader = {
                        name = L("Announcements"),
                        type = "header",
                        width = "full",
                        order = 2.0
                    },
                    enableLevelUpAnnounceSolo = {
                        name = L("Announce Level Ups (Emote)"),
                        desc = L("Make a public emote when you level up"),
                        type = "toggle",
                        width = optionsWidth * 1.5,
                        order = 2.1
                    },
                    enableLevelUpAnnounceGroup = {
                        name = L("Announce Level Ups (Party Chat)"),
                        desc = L("Announce in party chat when you level up"),
                        type = "toggle",
                        width = optionsWidth * 1.5,
                        order = 2.2
                    },
                    enableLevelUpAnnounceGuild = {
                        name = L("Announce Level Ups (Guild Chat)"),
                        desc = L("Announce in guild chat when you level up"),
                        type = "toggle",
                        width = optionsWidth * 1.5,
                        order = 2.3
                    },
                    enableCompleteStepAnnouncements = {
                        name = L("Announce Step completion"),
                        desc = L("Announce in party chat when you complete certain quests (.complete)"),
                        type = "toggle",
                        width = optionsWidth * 1.5,
                        order = 2.4
                    },
                    enableCollectStepAnnouncements = {
                        name = L("Announce Step collection"),
                        desc = L("Announce in party chat when you collect all the items relevant to a quest (.collect)"),
                        type = "toggle",
                        width = optionsWidth * 1.5,
                        order = 2.5
                    },
                    enableFlyStepAnnouncements = {
                        name = L("Announce Step flying timers"),
                        desc = L("Announce in party chat where you're flying and how long until you arrive"),
                        type = "toggle",
                        width = optionsWidth * 1.5,
                        order = 2.6
                    },
                    ignoreQuestieConflicts = {
                        name = L("Ignore Questie announcements"),
                        desc = L("Send quest and collect step announcements even if Questie is enabled"),
                        type = "toggle",
                        width = "full",
                        order = 2.7,
                        hidden = not _G.Questie
                    },
                    groupCoordinationHeader = {
                        name = _G.TUTORIAL_TITLE18,
                        type = "header",
                        width = "full",
                        order = 3.0
                    },
                    alwaysSendBranded = {
                        name = L("Send announcements without another RXP user in group"),
                        desc = L("Without this checked we will only send announcements if another RestedXP User is in your group"),
                        type = "toggle",
                        width = "full",
                        order = 3.1
                    },
                    shareQuests = {
                        name = L("Automatic quest sharing"), -- TODO: Localize this setting
                        desc = L("Whenever you accept a quest in the guide, the addon tries to share it with your group"),
                        type = "toggle",
                        width = optionsWidth,
                        order = 3.2
                    },
                    activePartyStepsV2Header = {
                        name = L("Active Party Step v2"),
                        type = "header",
                        width = "full",
                        order = 4.0,
                    },
                    enableV2ActivePartyStepsFrame = {
                        name = L("Enable Active Party Step v2"),
                        -- desc = L"",
                        type = "toggle",
                        width = optionsWidth * 1.5,
                        order = 4.1,
                        confirm = requiresReload,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            _G.ReloadUI()
                        end,
                    },
                    activePartyStepsV2WindowScale = {
                        name = L("Window Scale"),
                        -- desc = L(""),
                        type = "range",
                        width = optionsWidth,
                        order = 4.2,
                        min = 0.5,
                        max = 2,
                        step = 0.05,
                        isPercent = true,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.v2:UpdateActiveStepTheme()
                        end,
                        disabled = function()
                            return not self.profile.enableV2ActivePartyStepsFrame
                        end
                    },
                    activePartyStepsV2HideBackground = {
                        name = L("Hide Party Background"),
                        desc = L("Make background transparent"),
                        type = "toggle",
                        width = optionsWidth,
                        order = 4.3,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.v2:UpdateActiveStepTheme()
                        end,
                        disabled = function()
                            return not self.profile.enableV2ActivePartyStepsFrame
                        end
                    },
                    shareActiveSteps = {
                        name = L("Share Active Step "),
                        desc = L("Share your Active Step with party members"),
                        type = "toggle",
                        width = optionsWidth,
                        order = 4.4,
                    }
                }
            },
            tipsPanel = {
                type = "group",
                name = L("Tips"), -- TODO locale
                order = 7,
                args = {
                    enableTips = {
                        name = L("Enable Tips"), -- TODO locale
                        type = "toggle",
                        width = optionsWidth,
                        order = 1.1,
                        confirm = requiresReload,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            _G.ReloadUI()
                        end,
                    },
                    enableTipsFrame = {
                        name = L("Enable Tips Frame"), -- TODO locale
                        type = "toggle",
                        width = optionsWidth,
                        order = 1.2,
                        disabled = function()
                            return not self.profile.enableTips
                        end,
                        hidden = true -- TODO Zarant
                    },
                    drowningHeader = {
                        name = _G.STRING_ENVIRONMENTAL_DAMAGE_DROWNING,
                        type = "header",
                        width = "full",
                        order = 2.0
                    },
                    enableDrowningWarning = {
                        name = L("Enable Warning"), -- TODO locale
                        type = "toggle",
                        width = optionsWidth,
                        order = 2.1,
                        disabled = function()
                            return not self.profile.enableTips
                        end
                    },
                    enableDrowningWarningSound = {
                        name = L("Enable Warning Sound"), -- TODO locale
                        type = "toggle",
                        width = optionsWidth,
                        order = 2.2,
                        disabled = function()
                            return not self.profile.enableTips or
                                       not self.profile.enableDrowningWarning
                        end
                    },
                    drowningThreshold = {
                        name = L("Threshold"), -- TODO locale
                        type = "range",
                        width = optionsWidth,
                        order = 2.3,
                        min = 0.05,
                        max = 0.5,
                        step = 0.05,
                        isPercent = true,
                        disabled = function()
                            return not self.profile.enableTips or
                                       not self.profile.enableDrowningWarning
                        end
                    },
                    enableDrowningScreenFlash = {
                        name = _G.SHOW_FULLSCREEN_STATUS_TEXT,
                        desc =
                            L"Flashes the screen corners when in danger of drowning",
                        type = "toggle",
                        width = optionsWidth,
                        order = 2.4,
                        disabled = function()
                            return not self.profile.enableTips or
                                       not self.profile.enableDrowningWarning
                        end
                    },
                    emergencyHeader = {
                        name = L("Emergency Actions"), -- TODO locale
                        type = "header",
                        width = "full",
                        order = 3.0,
                        hidden = not (addon.tips and addon.tips:CanEmergencyActions())
                    },
                    enableEmergencyActions = {
                        name = L("Enable Warning"), -- TODO locale
                        type = "toggle",
                        width = optionsWidth,
                        order = 3.1,
                        disabled = function()
                            return not self.profile.enableTips
                        end,
                        hidden = not (addon.tips and addon.tips:CanEmergencyActions())
                    },
                    emergencyThreshold = {
                        name = L("Threshold"), -- TODO locale
                        type = "range",
                        width = optionsWidth,
                        order = 3.2,
                        min = 0.05,
                        max = 0.40,
                        step = 0.05,
                        isPercent = true,
                        disabled = function()
                            return not self.profile.enableTips or
                                       not self.profile.enableEmergencyActions
                        end,
                        hidden = not (addon.tips and addon.tips:CanEmergencyActions())
                    },
                    enableEmergencyIconAnimations = {
                        name = L("Enable Animations"), -- TODO locale
                        type = "toggle",
                        width = optionsWidth,
                        order = 3.3,
                        disabled = function()
                            return not self.profile.enableTips or
                                       not self.profile.enableEmergencyActions
                        end,
                        hidden = not (addon.tips and addon.tips:CanEmergencyActions())
                    },
                    enableEmergencyScreenFlash = {
                        name = _G.SHOW_FULLSCREEN_STATUS_TEXT,
                        desc =
                            L"Flashes the screen corners when an emergency action is recommended", -- TODO locale
                        type = "toggle",
                        width = optionsWidth,
                        order = 3.4,
                        disabled = function()
                            return not self.profile.enableTips or
                                       not self.profile.enableEmergencyActions
                        end,
                        hidden = not (addon.tips and addon.tips:CanEmergencyActions())
                    },
                    dangerousMobsHeader = {
                        name = addon.gameVersion < 30000 and L("Dangerous Mobs Tracking") or L("Rare Tracker"),
                        type = "header",
                        width = "full",
                        order = 4.0,
                        hidden = function()
                            return not addon.dangerousMobs
                        end
                    },
                    showDangerousMobsMap = {
                        name = L("Track Mobs on Map"), -- TODO locale
                        desc =
                            L"Displays dangerous mobs and patrols on your map (WIP)",
                        type = "toggle",
                        width = optionsWidth,
                        order = 4.1,
                        set = function(info, value)
                            -- addon.settings.profile.showDangerousMobsMap = value
                            SetProfileOption(info, value)
                            addon.UpdateMap()
                        end,
                        disabled = function()
                            return not self.profile.enableTips
                        end,
                        hidden = function()
                            return not addon.dangerousMobs or addon.gameVersion > 30000
                        end
                    },
                    showDangerousUnitscan = {
                        name = L("Scan for dangerous mobs"), -- TODO locale
                        desc =
                            L"Displays dangerous mobs and patrols on the targeting window (WIP)",
                        type = "toggle",
                        width = optionsWidth,
                        order = 4.2,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.settings.profile.showDangerousUnitscan = value
                            addon.tips:LoadDangerousMobs(true)
                        end,
                        disabled = function()
                            return not self.profile.enableTips
                        end,
                        hidden = function()
                            return not unitscanEnabled or not addon.dangerousMobs or addon.gameVersion > 30000
                        end
                    },
                    showRares = {
                        name = L("Track Rare Mobs"), -- TODO locale
                        desc = addon.rareDesc,
                        type = "toggle",
                        width = optionsWidth,
                        order = 4.3,
                        set = function(info, value)
                            -- addon.settings.profile.showDangerousMobsMap = value
                            SetProfileOption(info, value)
                            addon.UpdateMap()
                        end,
                        disabled = function()
                            return not self.profile.enableTips
                        end,
                        hidden = function()
                            return not addon.dangerousMobs or addon.gameVersion < 20000
                        end
                    },
                    ignoreDuplicateRares = {
                        name = L("Skip mobs already killed"), -- TODO locale
                        desc = L("Don't show on the map rare mobs you already killed for their respective achievement"),
                        type = "toggle",
                        width = optionsWidth,
                        order = 4.31,
                        set = function(info, value)
                            -- addon.settings.profile.showDangerousMobsMap = value
                            SetProfileOption(info, value)
                            addon.tips:LoadDangerousMobs(true)
                            addon:ReloadGuide(true)
                        end,
                        disabled = function()
                            return not self.profile.enableTips
                        end,
                        hidden = function()
                            return not addon.dangerousMobs or addon.gameVersion < 20000
                        end
                    },
                    showTreasures = {
                        name = L("Track Treasures"), -- TODO locale
                        desc = addon.treasureDesc,
                        type = "toggle",
                        width = optionsWidth,
                        order = 4.32,
                        set = function(info, value)
                            -- addon.settings.profile.showDangerousMobsMap = value
                            SetProfileOption(info, value)
                            addon.UpdateMap()
                        end,
                        disabled = function()
                            return not self.profile.enableTips
                        end,
                        hidden = function()
                            return not addon.dangerousMobs or addon.gameVersion < 20000
                        end
                    },
                    itemUpgradesHeader = {
                        name = addon.player.level ~= _G.GetMaxPlayerLevel() and
                            _G.ITEM_UPGRADE or fmt("%s - %s", _G.ITEM_UPGRADE, _G.GUILD_RECRUITMENT_MAXLEVEL),
                        type = "header",
                        width = "full",
                        order = 5.0,
                        hidden = function()
                            return not addon.itemUpgrades
                        end
                    },
                    enableItemUpgrades = {
                        name = L("Enable Item Upgrade"),
                        desc =
                            L("Calculates item upgrades with Tactics' effective power weights"),
                        type = "toggle",
                        width = optionsWidth,
                        order = 5.1,
                        hidden = function()
                            return not addon.itemUpgrades
                        end,
                        confirm = requiresReload,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            _G.ReloadUI()
                        end,
                        disabled = function()
                            return not self.profile.enableTips or
                                       addon.player.level == addon.player.maxlevel
                        end
                    },
                    itemUpgradeSpec = {
                        name = _G.TALENTS,
                        -- desc = L("Choose active theme"),
                        type = "select",
                        width = optionsWidth,
                        order = 5.2,
                        get = function()
                            return self.profile.itemUpgradeSpec or
                                       addon.player.localeClass
                        end,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.itemUpgrades:Setup()
                        end,
                        values = function()
                            return addon.itemUpgrades:GetSpecWeights() or {}
                        end,
                        hidden = function()
                            return not addon.itemUpgrades
                        end,
                        disabled = function()
                            return not self.profile.enableTips or
                                       not (self.profile.enableItemUpgrades or self.profile.enableActiveItemUpgrades) or
                                       addon.player.level == addon.player.maxlevel or
                                       addon.itemUpgrades:GetSpecWeights() ==
                                       nil
                        end
                    },
                    enableTotalEP = {
                        name = L("Always Show Total EP"), -- TODO locale
                        type = "toggle",
                        width = optionsWidth,
                        order = 5.3,
                        hidden = function()
                            return not addon.itemUpgrades
                        end,
                        disabled = function()
                            return not (self.profile.enableTips and
                                       self.profile.enableItemUpgrades) or
                                       addon.player.level == addon.player.maxlevel
                        end
                    },
                    disableUpgradeTooltip = {
                        name = L("Disable Tooltips"), -- TODO locale
                        --desc = L("Displays upgrade information on items"),
                        type = "toggle",
                        width = optionsWidth * 1.5,
                        order = 5.5,
                        hidden = function()
                            return not addon.itemUpgrades
                        end,
                        disabled = function()
                            return not (self.profile.enableTips and
                                       self.profile.enableItemUpgrades and
                                       self.profile.enableQuestChoiceRecommendation) or
                                       addon.player.level == addon.player.maxlevel
                        end
                    },
                    allowUntrainedWeaponRecommendations = {
                        name = L("Allow Untrained Recommendations"),
                        desc = L("Include untrained weapon recommendations"),
                        type = "toggle",
                        width = optionsWidth * 1.5,
                        order = 5.6,
                        hidden = function()
                            return not addon.itemUpgrades
                        end,
                        disabled = function()
                            return not (self.profile.enableTips and
                                       self.profile.enableItemUpgrades) or
                                       addon.player.level == addon.player.maxlevel
                        end
                    },
                    enableItemUpgradesAH = {
                        name = fmt("%s %s", _G.ENABLE,
                                   _G.MINIMAP_TRACKING_AUCTIONEER),
                        desc = L("Auction Item Search"),
                        type = "toggle",
                        width = optionsWidth,
                        order = 5.7,
                        hidden = function()
                            return not addon.itemUpgrades or addon.game == "CATA"
                        end,
                        disabled = function()
                            return not (self.profile.enableTips and
                                       self.profile.enableItemUpgrades) or
                                       addon.player.level == addon.player.maxlevel
                        end,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.itemUpgrades.AH:Setup()
                        end
                    }
                }
            },
            helpPanel = {
                type = "group",
                name = _G.HELP_LABEL,
                order = 9,
                args = {}
            },
            lookAndFeel = {
                type = "group",
                name = L("Look and Feel"), -- TODO
                order = 10,
                args = {
                    activeTheme = {
                        name = L("Choose Theme"), -- TODO locale
                        desc = L("Choose active theme"),
                        type = "select",
                        width = optionsWidth,
                        order = 1.1,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon:ReloadTheme()
                        end,
                        values = function()
                            return addon:GetThemeOptions()
                        end,
                        --[[disabled = function()
                            -- Disable selector if GA/Hardcore as they're special and branded
                            return RXPCData.GA or self.profile.hardcore
                        end]]
                    },
                    customThemeBackground = {
                        name = _G.BACKGROUND,
                        desc = L("Set primary background"),
                        type = "color",
                        width = optionsWidth,
                        order = 1.2,
                        hasAlpha = true,
                        get = function()
                            return unpack(self.profile.customTheme.background)
                        end,
                        set = function(_, r, g, b, a)
                            self.profile.customTheme.background = {
                                r, g, b, a or 1
                            }
                            addon:ReloadTheme()
                        end,
                        hidden = function()
                            return self.profile.activeTheme ~= 'Custom'
                        end,
                    },
                    customThemeBottomFrameBG = {
                        name = L("Step List Background"), -- TODO locale
                        desc = L("Step List Background"),
                        type = "color",
                        width = optionsWidth,
                        order = 1.3,
                        hasAlpha = true,
                        get = function()
                            return
                                unpack(self.profile.customTheme.bottomFrameBG)
                        end,
                        set = function(_, r, g, b, a)
                            self.profile.customTheme.bottomFrameBG = {
                                r, g, b, a or 1
                            }
                            addon:ReloadTheme()
                        end,
                        hidden = function()
                            return self.profile.activeTheme ~= 'Custom'
                        end,
                    },
                    customThemeBottomFrameHighlight = {
                        name = L("Step Highlight"), -- TODO locale
                        desc = L("Step mouseover highlight color"),
                        type = "color",
                        width = optionsWidth,
                        order = 1.4,
                        hasAlpha = true,
                        get = function()
                            return unpack(
                                       self.profile.customTheme
                                           .bottomFrameHighlight)
                        end,
                        set = function(_, r, g, b, a)
                            self.profile.customTheme.bottomFrameHighlight = {
                                r, g, b, a or 1
                            }
                            addon:ReloadTheme()
                        end,
                        hidden = function()
                            return self.profile.activeTheme ~= 'Custom'
                        end,
                        disabled = function() return addon.v2:IsEnabled() end,
                    },
                    customThemeMapPins = {
                        name = L("Map Pins"), -- TODO locale
                        desc = L("Map Pin color"),
                        type = "color",
                        width = optionsWidth,
                        order = 1.5,
                        hasAlpha = true,
                        get = function()
                            return unpack(self.profile.customTheme.mapPins)
                        end,
                        set = function(_, r, g, b, a)
                            self.profile.customTheme.mapPins = {r, g, b, a or 1}
                            addon:ReloadTheme()
                        end,
                        hidden = function()
                            return self.profile.activeTheme ~= 'Custom'
                        end,
                        disabled = function() return addon.v2:IsEnabled() end,
                    },
                    customThemeTooltip = {
                        name = L("Tooltip"), -- TODO locale
                        desc = L("RGB hex color code"),
                        type = "input", -- TODO color then convert
                        width = optionsWidth,
                        order = 1.6,
                        get = function()
                            -- Skip '|c' and ending 'FF'
                            return self.profile.customTheme.tooltip:sub(3, -3)
                        end,
                        set = function(_, value)
                            self.profile.customTheme.tooltip = fmt('|c%sFF',
                                                                   value)
                            addon:ReloadTheme()
                        end,
                        hidden = function()
                            return self.profile.activeTheme ~= 'Custom'
                        end,
                        disabled = function() return addon.v2:IsEnabled() end,
                    },
                    customThemeFont = {
                        name = L("Font"), -- TODO locale
                        desc = L("Font Path"),
                        type = "input",
                        width = optionsWidth,
                        order = 1.7,
                        get = function()
                            return self.profile.customTheme.font
                        end,
                        validate = function(_, fontPath)
                            local currentFont =
                                addon.RXPFrame.Footer.text:GetFontObject()

                            local isValid =
                                addon.RXPFrame.GuideName.text:SetFont(fontPath,
                                                                      9, "")
                            addon.RXPFrame.GuideName.text:SetFontObject(
                                currentFont)

                            return isValid
                        end,
                        set = function(_, value)
                            self.profile.customTheme.font = value
                            -- TODO replace \ with \\

                            addon:ReloadTheme()
                        end,
                        hidden = function()
                            return self.profile.activeTheme ~= 'Custom'
                        end,
                    },
                    customThemeTextColor = {
                        name = L("Text Color"), -- TODO locale
                        desc = L("Requires Reload to take effect"),
                        type = "color",
                        width = optionsWidth,
                        order = 1.8,
                        get = function()
                            return unpack(self.profile.customTheme.textColor)
                        end,
                        set = function(_, r, g, b, a)
                            self.profile.customTheme.textColor = {
                                r, g, b, a or 1
                            }
                            addon:ReloadTheme()
                        end,
                        hidden = function()
                            return self.profile.activeTheme ~= 'Custom'
                        end,
                    },
                    customThemeApply = {
                        name = _G.APPLY,
                        type = 'execute',
                        width = optionsWidth,
                        order = 1.9,
                        confirm = requiresReload,
                        func = function() _G.ReloadUI() end,
                    },
                    customThemeReset = {
                        name = _G.RESET,
                        type = 'execute',
                        width = optionsWidth,
                        order = 1.91,
                        func = function()
                            self.profile.customTheme = CopyTable(addon.customThemeBase)
                            addon:ReloadTheme()
                        end,
                        hidden = function()
                            return self.profile.activeTheme ~= 'Custom'
                        end,
                    },
                    enableThemeLiveReload = {
                        name = L("Preview Changes"),
                        desc = L("Preview theme changes"),
                        type = "toggle",
                        width = optionsWidth,
                        order = 1.92,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            if value then addon:ReloadTheme() end
                        end,
                    },
                    previewFramePositions = {
                        name = fmt(L("%s Frame Positions"), _G.PREVIEW),
                        desc = fmt(L("%s Frame Positions"), _G.PREVIEW),
                        type = 'execute',
                        width = optionsWidth,
                        order = 1.93,
                        confirm = function()
                            return L("This action will reload your current guide when toggled off.\nAre you sure?")
                        end,
                        func = function()
                            addon.settings:EnableFramePreviews()
                        end,
                        disabled = function() return addon.v2:IsEnabled() end,
                    },
                    textColorsHeader = {
                        name = _G.LOCALE_TEXT_LABEL,
                        type = "header",
                        width = "full",
                        order = 2.0
                    },
                    textEnemyColor = {
                        name = _G.COMBATLOG_HIGHLIGHT_KILL,
                        desc = L("Requires Reload to take effect"),
                        type = "color",
                        width = optionsWidth,
                        order = 2.1,
                        get = function()
                            return self:HexToRGB(self.profile.textEnemyColor)
                        end,
                        set = function(_, r, g, b, a)
                            self.profile.textEnemyColor = self:RGBToString(r, g, b, a)
                            self:RefreshTextColors()
                        end,
                    },
                    textFriendlyColor = {
                        name = _G.FRIENDLY,
                        desc = L("Requires Reload to take effect"),
                        type = "color",
                        width = optionsWidth,
                        order = 2.2,
                        get = function()
                            return self:HexToRGB(self.profile.textFriendlyColor)
                        end,
                        set = function(_, r, g, b, a)
                            self.profile.textFriendlyColor = self:RGBToString(r, g, b, a)
                            self:RefreshTextColors()
                        end,
                    },
                    textLootColor = {
                        name = _G.LOOT,
                        desc = L("Requires Reload to take effect"),
                        type = "color",
                        width = optionsWidth,
                        order = 2.3,
                        get = function()
                            return self:HexToRGB(self.profile.textLootColor)
                        end,
                        set = function(_, r, g, b, a)
                            self.profile.textLootColor = self:RGBToString(r, g, b, a)
                            self:RefreshTextColors()
                        end,
                    },
                    textWarnColor = {
                        name = L("Warning"),
                        desc = L("Requires Reload to take effect"),
                        type = "color",
                        width = optionsWidth,
                        order = 2.4,
                        get = function()
                            return self:HexToRGB(self.profile.textWarnColor)
                        end,
                        set = function(_, r, g, b, a)
                            self.profile.textWarnColor = self:RGBToString(r, g, b, a)
                            self:RefreshTextColors()
                        end,
                    },
                    textPickColor = {
                        name = L("Pick Up"),
                        desc = L("Requires Reload to take effect"),
                        type = "color",
                        width = optionsWidth,
                        order = 2.5,
                        get = function()
                            return self:HexToRGB(self.profile.textPickColor)
                        end,
                        set = function(_, r, g, b, a)
                            self.profile.textPickColor = self:RGBToString(r, g, b, a)
                            self:RefreshTextColors()
                        end,
                    },
                    textBuyColor = {
                        name = L("Buy"),
                        desc = L("Requires Reload to take effect"),
                        type = "color",
                        width = optionsWidth,
                        order = 2.6,
                        get = function()
                            return self:HexToRGB(self.profile.textBuyColor)
                        end,
                        set = function(_, r, g, b, a)
                            self.profile.textBuyColor = self:RGBToString(r, g, b, a)
                            self:RefreshTextColors()
                        end,
                    },
                    customTextColorApply = {
                        name = _G.APPLY,
                        type = 'execute',
                        width = optionsWidth,
                        order = 2.9,
                        confirm = requiresReload,
                        func = function() _G.ReloadUI() end, -- TODO easier redraw?
                    },
                    customTextColorReset = {
                        name = _G.RESET,
                        type = 'execute',
                        width = optionsWidth,
                        order = 2.91,
                        func = function()
                            self:ResetTextColors()
                        end,
                    },
                    disableColorText = {
                        name = L("Disable Colors"),
                        type = 'execute',
                        width = optionsWidth,
                        order = 2.92,
                        func = function()
                            self:DisableTextColors()
                        end,
                    },
                    guideWindowHeader = {
                        name = L("Guide Window"),
                        type = "header",
                        width = "full",
                        order = 3.0
                    },
                    windowScale = {
                        name = L("Window Scale"),
                        desc =
                            L"Scale of the Main Window, use alt+left click on the main window to resize it",
                        type = "range",
                        width = optionsWidth,
                        order = 3.1,
                        min = 0.2,
                        max = 2,
                        step = 0.05,
                        isPercent = true,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.RXPFrame:SetScale(value)
                            addon.ui.v2.configurator:SetScale(value)

                            if addon.v2:IsEnabled() then
                                local window = addon.v2:GetGuideWindowAnchorFrame()

                                if window then window:SetScale(value) end

                                addon.v2.events:Trigger("GuideWindowRefresh", "layout")
                            end
                        end
                    },
                    guideFontSize = {
                        name = L("Guide Font Size"), -- TODO locale
                        desc = L("Change font size of the Guide Window"),
                        type = "range",
                        width = optionsWidth,
                        order = 3.2,
                        min = 9,
                        max = 18,
                        step = 1,
                        confirm = requiresReload,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            _G.ReloadUI()
                        end
                    },
                    anchorOrientation = {
                        name = L("Current step frame anchor"),
                        desc =
                            L"Sets the current step frame to grow from bottom to top or top to bottom",
                        type = "select",
                        values = {top = _G.TRACK_QUEST_TOP_SORTING, bottom = L("Bottom")},
                        sorting = {"top", "bottom"},
                        width = optionsWidth,
                        order = 3.3,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.RXPFrame.SetStepFrameAnchor()
                        end
                    },
                    showStepList = { -- Not actually a direct setting, indirectly frameHeight
                        name = L("Show step list"),
                        desc =
                            L"Show/Hide the bottom frame listing all the steps of the current guide",
                        type = "toggle",
                        width = optionsWidth,
                        order = 3.4,
                        get = function()
                            return self:IsStepListShown()
                        end,
                        set = function(_, value)
                            self:SetStepListShown(value)
                        end,
                    },
                    hideCompletedSteps = {
                        name = L("Hide completed steps"),
                        desc =
                            L"Only shows current and future steps on the step list window",
                        type = "toggle",
                        width = optionsWidth,
                        order = 3.5,
                        set = function(_, value) self:SetHideCompletedSteps(value) end
                    },
                    showUnusedGuides = {
                        name = L("Show unused guides"),
                        desc =
                            L"Displays guides that are not applicable for your class/race such as starting zones for other races",
                        type = "toggle",
                        width = optionsWidth,
                        order = 3.6,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.RXPFrame.GenerateMenuTable()
                        end
                    },
                    arrowHeader = {
                        name = L("Waypoint Arrow"), -- TODO locale
                        type = "header",
                        width = "full",
                        order = 5.0
                    },
                    arrowScale = {
                        name = L("Arrow Scale"),
                        desc = L("Scale of the Waypoint Arrow"),
                        type = "range",
                        width = optionsWidth,
                        order = 5.1,
                        min = 0.2,
                        max = 2,
                        step = 0.05,
                        isPercent = true,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.arrowFrame:SetSize(32 * value, 32 * value)
                        end
                    },
                    arrowText = {
                        name = L("Arrow Text Size"),
                        desc = L("Size of the waypoint arrow text"),
                        type = "range",
                        width = optionsWidth,
                        order = 5.2,
                        min = 5,
                        max = 20,
                        step = 1,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.arrowFrame.text:SetFont(addon.font, value,
                                                          "OUTLINE")
                        end
                    },
                    useMeters = {
                        name = L("Show Distances in Meters"),
                        desc = L("Display distances on the waypoint arrow in meters instead of yards."),
                        type = "toggle",
                        width = optionsWidth,
                        order = 5.3,
                    },
                    resetArrowPosition = {
                        name = L("Reset Arrow Position"), -- TODO locale
                        order = 5.4,
                        type = "execute",
                        width = optionsWidth,
                        func = function()
                            addon.ResetArrowPosition()
                        end
                    },
                    activeItemsHeader = {
                        name = L("Active Items"),
                        type = "header",
                        width = "full",
                        order = 6.0
                    },
                    activeItemsScale = {
                        name = L("Active Item Scale"), -- TODO locale
                        desc = L("Scale of the Active Item frame"),
                        type = "range",
                        width = optionsWidth,
                        order = 6.1,
                        min = 0.8,
                        max = 3,
                        step = 0.05,
                        isPercent = true,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            if addon.activeItemWindow then addon.activeItemWindow:SetScale(value) end
                        end
                    },
                    activeItemHideBG = {
                        name = L("Hide Background"),
                        desc = L("Make background transparent"),
                        type = "toggle",
                        width = optionsWidth,
                        order = 6.2,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            if addon.activeItemWindow then addon.activeItemWindow:UpdateTheme() end
                        end
                    },
                    resetItemPosition = {
                        name = L("Reset Window Position"), -- TODO locale
                        order = 6.21,
                        type = "execute",
                        width = optionsWidth,
                        func = function()
                            addon.ResetItemPosition()
                        end
                    },
                    mapHeader = {
                        name = _G.MAP_OPTIONS_TEXT,
                        type = "header",
                        width = "full",
                        order = 7.1
                    },
                    hideMiniMapPins = {
                        name = L("Hide Mini Map Pins"),
                        type = "toggle",
                        width = optionsWidth,
                        order = 7.2,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.UpdateMap()
                        end
                    },
                    mapCircle = {
                        name = L("Highlight active map pins"),
                        desc =
                            L"Show a targeting circle around active map pins",
                        type = "toggle",
                        width = optionsWidth,
                        order = 7.3,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.UpdateMap()
                        end
                    },
                    numMapPins = {
                        name = L("Number of Map Pins"),
                        desc = L("Number of map pins shown on the world map"),
                        type = "range",
                        width = optionsWidth,
                        order = 7.4,
                        min = 0,
                        max = 20,
                        step = 1,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.UpdateMap()
                        end
                    },
                    worldMapPinScale = {
                        name = L("Map Pin Scale"),
                        desc = L("Adjusts the size of the world map pins"),
                        type = "range",
                        width = optionsWidth,
                        order = 7.5,
                        min = 0.05,
                        max = 1,
                        step = 0.05,
                        isPercent = true,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.UpdateMap()
                        end
                    },
                    vendorTreasurePinScale = {
                        name = fmt('%s %s', L("Vendor Treasures"),
                                   L("Map Pin Scale")),
                        desc = L("Adjusts the size of the world map pins"),
                        type = "range",
                        width = optionsWidth,
                        order = 7.6,
                        min = 0.05,
                        max = 1,
                        step = 0.05,
                        isPercent = true,
                        hidden = addon.game ~= "CLASSIC",
                        disabled = function()
                            return not self.profile.enableVendorTreasure
                        end,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.UpdateMap()
                        end
                    },
                    distanceBetweenPins = {
                        name = L("Distance Between Pins"),
                        desc =
                            L"If two or more steps are very close together, this addon will group them into a single pin on the map. Adjust this range to determine how close together two steps must be to form a group.",
                        type = "range",
                        width = optionsWidth,
                        order = 7.7,
                        min = 0.05,
                        max = 2,
                        step = 0.05,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.UpdateMap()
                        end
                    },
                    worldMapPinBackgroundOpacity = {
                        name = L("Map Pin Background Opacity"),
                        desc =
                            L"The opacity of the black circles on the map and mini map",
                        type = "range",
                        width = optionsWidth,
                        order = 7.8,
                        min = 0,
                        max = 1,
                        step = 0.05,
                        isPercent = true,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.UpdateMap()
                        end
                    }
                }
            },
            advancedSettings = {
                type = "group",
                name = L("Advanced Settings"),
                order = 20,
                args = {
                    enableBetaFeatures = {
                        name = L("Enable Beta Features"),
                        desc = function ()
                            return listBetaFeatures(L("Enables new features, forces reload to take effect"))
                        end,
                        type = "toggle",
                        width = optionsWidth,
                        order = 1,
                        confirm = requiresReload,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            addon.settings:SaveLocalProfile()
                            _G.ReloadUI()
                        end
                    },
                    debug = {
                        name = L("Enable Debug"),
                        type = "toggle",
                        width = optionsWidth,
                        order = 1.1
                    },
                    arrowHeader = {
                        name = L("Debug"),
                        type = "header",
                        width = "full",
                        order = 10
                    },
                    debugGetQuests = {
                        order = 10.1,
                        name = L("Get Completed Quests"),
                        type = 'execute',
                        func = function()
                            local out = ""
                            if C_QuestLog and C_QuestLog.GetAllCompletedQuestIDs then
                                for _, quest in ipairs(C_QuestLog.GetAllCompletedQuestIDs() or {}) do
                                    out = out .. tostring(quest) .. ","
                                end
                            elseif _G.GetQuestsCompleted then
                                for quest in pairs(_G.GetQuestsCompleted() or {}) do
                                    out = out .. tostring(quest) .. ","
                                end
                            else
                                return
                            end
                            addon.comms.OpenLink(out:sub(1,-2))
                        end,
                        hidden = function()
                            return not addon.settings.profile.debug
                        end
                    },
                    disableAutoSkip = {
                        name = L("Disable step skips"),
                        desc =
                            L"Ignores any kind of condition that causes a step to auto skip",
                        type = "toggle",
                        width = optionsWidth,
                        order = 10.2,
                    },
                    luaErrors = {
                        --Somehow this option got removed from the base UI in classic
                        name = _G.SHOW_LUA_ERRORS or "",
                        type = "toggle",
                        width = optionsWidth,
                        get = function()
                            return _G.GetCVarBool("scriptErrors")
                        end,
                        set = function(_, value)
                            _G.SetCVar("scriptErrors", value and "1" or "0")
                        end,
                        order = 10.25,
                    },
                    disableMapPins = {
                        --Gamepad is causing weird taint issues on beta
                        name = L("Disable Map Pins"),
                        type = "toggle",
                        width = optionsWidth,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            _G.ReloadUI()
                        end,
                        confirm = requiresReload,
                        order = 10.26,
                    },
                    questLogSize = {
                        name = L("Quest Log Size"),
                        type = "range",
                        width = optionsWidth,
                        order = 10.27,
                        min = 20,
                        max = 40,
                        step = 1,
                        get = function() return addon.questLog:GetMaxQuests() end,
                        set = function(info, value)
                            SetProfileOption(info, value)
                        end
                    },
                    debugQuestImport = {
                        order = 10.3,
                        name = L("Import Completed Quests"),
                        type = 'input',
                        multiline = true,
                        width = 'full',
                        get = function()
                            local q = addon.settings.profile.debugQuestImport
                            addon.ParseCompletedQuests(q)
                            return q
                        end,
                        set = function(self,text)
                            addon.settings.profile.debugQuestImport = text
                            addon.ParseCompletedQuests(text)
                        end,
                        hidden = function()
                            return not addon.settings.profile.debug
                        end,
                    },
                    enableHSbatch = {
                        name = L("Hearthstone batching"),
                        desc =
                            L"Enables the automation of the innkeeper prompt, where you can set your home location in the same server tick you're teleporting away",
                        type = "toggle",
                        width = optionsWidth,
                        order = 1.4,
                        hidden = addon.gameVersion > 50000
                    },
                    batchSize = {
                        name = L("Batching window size (ms)"),
                        desc =
                            L"Adjusts the batching window tolerance, used for hearthstone batching. Increase this value if you're experiencing framerate drops when using your Hearthstone",
                        type = "range",
                        width = optionsWidth,
                        order = 1.5,
                        min = 1,
                        max = 50,
                        step = 0.500001,
                        hidden = addon.gameVersion > 50000,
                        disabled = function()
                            return not addon.settings.profile.enableHSbatch
                        end
                    },
                    updateFrequency = {
                        name = L("Update Frequency (ms)"),
                        desc =
                            L"Defines how often the addon updates in milliseconds, increase this if you're having performance issues",
                        type = "range",
                        width = optionsWidth,
                        order = 1.6,
                        min = 5,
                        max = 150,
                        step = 5,
                        confirm = requiresReload,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            _G.ReloadUI()
                        end
                    },
                    preLoadData = {
                        name = L("Pre load all data"),
                        desc =
                            L"Loads all addon data upfront, instead of loading the data slowly over time. This increases loading screen times, only enable this option if you are experiencing frame rate drops",
                        type = "toggle",
                        width = optionsWidth,
                        order = 1.65,
                    },
                    enableAddonIncompatibilityCheck = {
                        name = L("Check for Addon Incompatibility"), -- TODO locale
                        desc = L("Check loaded addons for known compatibility issues with RXP"),
                        type = "toggle",
                        width = "full",
                        order = 1.66,
                        set = function(info, value)
                            SetProfileOption(info, value)
                            if value then
                                self:CheckAddonCompatibility()
                            end
                        end
                    },
                    optimizePerformance = {
                        name = L"Low Quality Settings",
                        desc = _G.OPTION_TOOLTIP_COMBAT_TARGET_MODE_NEW,
                        order = 1.3,
                        type = "toggle", -- type = "execute",
                        width = optionsWidth,
                        confirm = requiresReload,
                        get = function()
                            local p = self.profile
                            return
                                not (p.enableTargetAutomation or p.enableTips or
                                    p.enableTracker or p.checkVersions or
                                    p.enableLevelUpAnnounceSolo or
                                    p.enableLevelUpAnnounceGroup or
                                    p.enableFlyStepAnnouncements or
                                    p.alwaysSendBranded or p.checkVersions or
                                    p.enableLevelingReportInspections or
                                    p.enableVendorTreasure or
                                    p.enableActiveItemUpgrades or
                                    p.enableItemUpgrades or
                                    p.enableItemUpgradesAH or
                                    p.hideCompletedSteps or
                                    p.showUnusedGuides or
                                    not p.preLoadData or
                                    p.updateFrequency < 150)
                                    --or addon.RXPFrame.BottomFrame:GetHeight() < 35
                        end,
                        set = function(_, value)
                            -- Disable all supplemental
                            -- Support re-enabling with (most) defaults
                            local p = self.profile
                            value = not value
                            p.enableTargetAutomation = value
                            p.enableTips = value
                            p.enableTracker = value
                            p.checkVersions = value
                            p.enableLevelUpAnnounceSolo = value
                            p.enableLevelUpAnnounceGroup = value
                            p.enableFlyStepAnnouncements = value
                            p.alwaysSendBranded = value
                            p.checkVersions = value
                            p.enableLevelingReportInspections = value
                            p.enableVendorTreasure = value
                            p.enableActiveItemUpgrades = value
                            p.enableItemUpgrades = value
                            p.enableItemUpgradesAH = value
                            p.hideCompletedSteps = value
                            p.showUnusedGuides = value
                            if value == true then
                                p.updateFrequency = 75
                            else
                                p.updateFrequency = 150
                                p.preLoadData = true
                            end

                            -- Only impact step list if disabling
                            if not value then
                                self:SetStepListShown(false)
                            end

                            _G.ReloadUI()
                        end
                    },
                    skipMissingPreReqs = {
                        name = L("Skip quests with missing pre-requisites"),
                        desc =
                            L"Automatically skip tasks in which you don't have the required quest pre-requisites\n(Requires Questie)",
                        type = "toggle",
                        width = optionsWidth,
                        order = 10,
                        hidden = true or not _G.QuestieLoader, -- Not used
                        disabled = true -- Not used
                    }
                }
            }
        }
    }

    local activeTargetBindings = {
        "FriendlyButton1", "FriendlyButton2", "FriendlyButton3", "FriendlyButton4",
        "EnemyButton1", "EnemyButton2", "EnemyButton3", "EnemyButton4",
    }
    local targetingOptions = optionsTable.args.targeting.args
    local command
    for index, button in _G.ipairs(activeTargetBindings) do
        command = "CLICK RXPTargetFrame_" .. button .. ":LeftButton"

        targetingOptions[button] = {
            name = _G["BINDING_NAME_" .. command],
            type = "description",
            fontSize = "medium",
            width = "relative",
            relWidth = optionsWidth * 0.35,
            order = 3.32 + index * 0.02,
        }

        targetingOptions[button .. "Keybind"] = {
            name = "",
            desc = _G["BINDING_NAME_" .. command],
            type = "keybinding",
            width = "relative",
            relWidth = optionsWidth * 0.25,
            order = targetingOptions[button].order + 0.01,
            arg = command,
            disabled = function()
                return _G.InCombatLockdown()
            end,
            get = function(info)
                return _G.GetBindingKey(info.arg)
            end,
            set = function(info, key)
                if _G.InCombatLockdown() then return end

                local currentKey = _G.GetBindingKey(info.arg)

                if key == "" then
                    if not currentKey then return end
                elseif _G.GetBindingAction(key) == info.arg or not _G.SetBinding(key, info.arg) then
                    return
                end

                if currentKey then _G.SetBinding(currentKey) end

                _G.SaveBindings(_G.GetCurrentBindingSet())
            end,
        }
    end

    -- Build FAQ items
    local helpBatch = 2
    for q, a in pairs(addon.help) do
        optionsTable.args.helpPanel.args[helpBatch .. "q"] = {
            order = helpBatch + 0.1,
            name = q,
            type = "header",
            width = "full"
        }

        optionsTable.args.helpPanel.args[helpBatch .. "a"] = {
            order = helpBatch + 0.2,
            name = a,
            type = "description",
            width = "full",
            fontSize = "medium"
        }
        helpBatch = helpBatch + 1
    end

    for title, data in pairs(addon.compatibility) do
        optionsTable.args.helpPanel.args[helpBatch .. "a"] = {
            order = helpBatch + 0.1,
            name = title,
            type = "header",
            width = "full",
            hidden = function() return not incompatibleAddons[title] end
        }

        optionsTable.args.helpPanel.args[helpBatch .. "d"] = {
            order = helpBatch + 0.2,
            name = fmt("%s %s\n\n%s", title, data.Reason, data.Recommendation),
            type = "description",
            width = "full",
            fontSize = "medium",
            hidden = function() return not incompatibleAddons[title] end
        }
        helpBatch = helpBatch + 1
    end

    addon.settings.routingOptions = {}
    for entry in pairs(optionsTable.args.guideRoutingSettings.args) do
        table.insert(addon.settings.routingOptions, entry)
    end

    AceConfig:RegisterOptionsTable(addon.title, optionsTable)

    local profileOptions = LibStub("AceDBOptions-3.0"):GetOptionsTable(settingsDB)
    profileOptions.args = copy(profileOptions.args)
    profileOptions.order = 20
    optionsTable.args.profiles = profileOptions

    -- Add in reload prompt to Ace default pane
    profileOptions.args["reloadUI"] = {
        order = 0,
        name = L("Reload guides and UI"),
        type = 'execute',
        func = function() _G.ReloadUI() end,
        disabled = function()
            return loadedProfileKey == settingsDB.keys.profile and not settingsDB.isResetting
        end
    }

    profileOptions.args["resetGuideProgress"] = {
        order = 0.1,
        name = L("Reset Guide Progress"),
        desc = L("Clear guide progress for current character"),
        type = "execute",
        width = optionsWidth,
        func = addon.ResetGuideProgress,
        confirm = function()
            return L("Clear guide progress for current character")
        end
    }

    profileOptions.args.defaultProfileHeader = {
        name = "",
        type = "header",
        width = "full",
        order = 900
    }

    profileOptions.args["setDefaultProfile"] = {
        order = 910,
        name = L("Set current profile as default"),
        type = 'execute',
        width = 1.5,
        func = function()
            addon.settings:SaveFramePositions()
            addon.settings.defaultProfileKey = settingsDB:GetCurrentProfile()
            RXPData.defaultProfile = {profile = copy(addon.settings.profile)}
        end,
        disabled = function()
            return addon.settings.defaultProfileKey == settingsDB:GetCurrentProfile()
        end
    }

    addon.RXPOptions = AceConfigDialog:AddToBlizOptions(addon.title)

    -- Ace3 ConfigDialog doesn't support embedding icons in header
    -- Directly references Ace3 built frame object
    -- Hackery ahead

    local f = addon.RXPOptions.obj.frame
    f.icon = f:CreateTexture()
    -- Theme load order, leave default settings branding unthemed
    f.icon:SetTexture("Interface/AddOns/" .. addonName ..
                          "/Textures/rxp_logo-64")
    f.icon:SetPoint("TOPRIGHT", -5, -5)

end

local function buildMinimapMenu()
    local menu = {}
    addon.RXPFrame:GenerateMenuTable(menu)

    table.insert(menu, #menu, {
        text = addon.settings.profile.showEnabled and _G.HIDE or _G.SHOW,
        notCheckable = 1,
        func = addon.settings.ToggleActive
    })

    return menu
end

function addon.settings:UpdateMinimapButton()
    if not addon.settings.profile.enableMinimapButton then return end

    if not addon.settings.minimapFrame then
        addon.settings.minimapFrame = CreateFrame("Frame", "RXP_MMMenuFrame",
                                                  UIParent,
                                                  "UIDropDownMenuTemplate")
    end

    local icon = addon.GetV1Texture("rxp_logo-64")
    if addon.v2:IsEnabled() then
        icon = addon.ui.v2:GetTexture("rxp-minimap-icon")
    end

    local minimapButton = LibDataBroker:NewDataObject(addonName, {
        type = "data source",
        label = addonName,
        icon = icon,
        tocname = addonName,
        OnClick = function(_, button)
            if button == "RightButton" then
                EasyMenu(buildMinimapMenu(), addon.settings.minimapFrame,
                            "cursor", 0, 0, "MENU")
            else
                addon.settings.ToggleActive()
            end
        end,
        OnTooltipShow = function(tooltip)
            tooltip:AddLine(addon.title)
            tooltip:AddLine(L"|cff909090Left Click: |cffffcc00Toggle Guide|r")
            tooltip:AddLine(L"|cff909090Right Click: |cffffcc00Show Menu|r")
        end
    })

    LibDBIcon:Register(addonName, minimapButton, self.profile.minimap);
end

function addon.settings.ToggleActive()
    addon.settings.profile.showEnabled = not addon.settings.profile.showEnabled
    if addon.settings.profile.showEnabled and addon.settings.profile.showFlightTimers then
        addon.ShowTimers()
    else
        addon.HideTimers()
    end

    local shown, isSecure
    for _, frame in pairs(addon.enabledFrames) do
        if frame.IsFeatureEnabled then
            shown, isSecure = frame.IsFeatureEnabled()
            if not (isSecure and InCombatLockdown()) and shown then
                frame:SetShown(addon.settings.profile.showEnabled)
            end
        elseif not addon.settings.profile.showEnabled then
            frame:Hide()
        end
    end

    addon.v2.events:Trigger("GuideWindowRefresh", "visibility",
                            addon.settings.profile.showEnabled and
                                not addon.settings.profile.hideGuideWindow)

    addon:CloseMenu()
end

local function CheckBuff(buffId)
    local UnitBuff = _G.UnitBuff or addon.UnitBuff
    local id = 0
    local i = 1
    while id do
        id = select(10, UnitBuff("player", i))
        if id == buffId then return true end
        i = i + 1
    end
end

local ITEM_RANGE = ITEM_LEVEL_RANGE_CURRENT:gsub("([%(%)])","%%%1")
ITEM_RANGE = ITEM_RANGE:gsub("%%d","%(%%d+%)")
local XPTEXT = strlower(POWER_TYPE_EXPERIENCE)

addon.settings.heirloomSlots = {}
local tooltipTimer = 0
local playerLevelCheck = 0

function addon.GetXPBonuses(ignoreBuffs,playerLevel)
    if C_Secrets and C_Secrets.ShouldAurasBeSecret() then
        return
    end
    local calculatedRate = not ignoreBuffs and CheckBuff(377749) and 1.5 or 1.0 -- Joyous Journeys

    --Fast track guild perk
    if addon.IsPlayerSpell(78632) then
        calculatedRate = calculatedRate + 0.1
    end

    if addon.game == "MOP" and UnitLevel('player') >= 85 then
        --5.4 xp rates
        calculatedRate = calculatedRate + 0.55
    end

    if addon.game == "RETAIL" then
        local cloakBonus = C_CurrencyInfo.GetCurrencyInfo(3001).quantity
        local warModeBonus = (C_PvP.IsWarModeActive() or CheckBuff(282559) or CheckBuff(269083) or CheckBuff(289954)) and C_PvP.GetWarModeRewardBonus() or 0
        local warbandBuff = C_UnitAuras.GetPlayerAuraBySpellID(430191)
        --1,2: xp buff, 3: max level
        local warbandBonus = warbandBuff and warbandBuff.points[1] or 0
        local function AchComplete(id)
            local _, _, _, completed = GetAchievementInfo(id)
            return completed
        end
        if addon.game == "RETAIL" and warbandBonus == 0 then
            --TODO: fix it from the midnight beta
            if UnitLevel('player') <= 80 then
                warbandBonus =
            --Midnight:
                        AchComplete(42332) and 25 or
                        AchComplete(42331) and 20 or
                        AchComplete(42330) and 15 or
                        AchComplete(42329) and 10 or
                        AchComplete(42328) and 5 or
            --War within:
                        AchComplete(19477) and 25 or
                        AchComplete(19476) and 20 or
                        AchComplete(19475) and 15 or
                        AchComplete(19460) and 10 or
                        AchComplete(19470) and 5 or
                        0
            end
        end
        local legionRemix = C_UnitAuras.GetPlayerAuraBySpellID(1232454)
        legionRemix = legionRemix and legionRemix.points[10] or 0
        calculatedRate = calculatedRate + (cloakBonus + warModeBonus + warbandBonus + legionRemix)/100
        return calculatedRate
    elseif addon.game == "WOTLK" then
        local itemData = addon.GetEquippedItemData(3) -- Shoulder
        if itemData and itemData.quality == INV_HEIRLOOM then
            calculatedRate = calculatedRate + 0.1
            addon.comms.PrettyDebug("Heirloom detected in Shoulder slot")
        end

        itemData = addon.GetEquippedItemData(5) -- Chest
        if itemData and itemData.quality == INV_HEIRLOOM then
            calculatedRate = calculatedRate + 0.1
            addon.comms.PrettyDebug("Heirloom detected in Chest slot")
        end
    else
        --Parses tooltips to figure out heirloom xp bonuses
        local tooltipShown
        local heirloomSlots = {}
        local lastScan = addon.settings.heirloomSlots
        local itemData
        for i = 1, _G.INVSLOT_LAST_EQUIPPED do
            itemData = addon.GetEquippedItemData(i)
            if itemData and itemData.quality == INV_HEIRLOOM then
                heirloomSlots[i] = 0
            end
        end
        --Disable trinket parsing:
        heirloomSlots[13] = nil
        heirloomSlots[14] = nil
        local currentLevel = UnitLevel('player')
        local t = GetTime()
        for i in pairs(heirloomSlots) do
            if (not lastScan[i] or t - tooltipTimer > 30 or playerLevelCheck ~=  currentLevel) then
                --print(i)
                GameTooltip:SetOwner(addon.RXPFrame, "ANCHOR_RIGHT")
                tooltipShown = true
                local minilvl,maxilvl
                GameTooltip:SetInventoryItem("player",i)
                for n = 2,GameTooltip:NumLines() do
                    local text = getglobal("GameTooltipTextLeft"..n):GetText() or ""
                    --print(text)
                    if not (minilvl and maxilvl) then
                        local tminlvl,tmaxlvl = text:match(ITEM_RANGE)
                        minilvl = tonumber(tminlvl)
                        maxilvl = tonumber(tmaxlvl)
                    else
                        local lower = strlower(text)
                        local xp = lower:match("(%d%d?)%%")
                        if xp and lower:find(XPTEXT) then
                            xp = tonumber(xp)/100
                            if maxilvl > (playerLevel or currentLevel) then
                                heirloomSlots[i] = xp
                                calculatedRate = calculatedRate + xp
                            end
                            break
                        end
                    end
                end
            else
                calculatedRate = calculatedRate + (lastScan[i] or 0)
            end
        end
        playerLevelCheck = playerLevel
        addon.settings.heirloomSlots = heirloomSlots
        if tooltipShown then
            tooltipTimer = t
            GameTooltip:Hide()
        end
    end
    return calculatedRate
end

function addon.settings:DetectXPRate(softUpdate)
    if C_Secrets and C_Secrets.ShouldAurasBeSecret() then
        C_Timer.After(5, function()
            addon.settings:DetectXPRate(softUpdate)
        end)
        return
    elseif not addon.settings.profile.enableAutomaticXpRate then
        return
    elseif addon.gameVersion < 20000 then
        local season = addon.GetSeason() or CheckBuff(362859) and 1

        --Anniversary realms
        local realm = C_Seasons and C_Seasons.HasActiveSeason() and C_Seasons.GetActiveSeason() or 0
        if realm == 11 or realm == 12 then
            addon.settings.profile.phase = 1
        else
            addon.settings.profile.phase = 6
        end
        if season == addon.settings.profile.season then return end


        addon.settings.profile.season = season

        if addon.currentGuide and addon.currentGuide.name then
            addon:LoadGuide(addon.currentGuide, 'onLoad')
        else
            addon.ReloadGuide()
        end

        addon.RXPFrame.GenerateMenuTable()

        return
    end

    local calculatedRate = addon.GetXPBonuses()
    addon:ScheduleTask(addon.RXPFrame.GenerateMenuTable)

    -- Bypass floating point comparison issues
    local increment = "%.2f"
    if addon.game == "RETAIL" then
        increment = "%.1f"
    end

    if fmt(increment, addon.settings.profile.xprate) == fmt(increment, calculatedRate) then
        return
    end

    addon.settings.profile.xprate = calculatedRate

    -- Gold assistant, ignore reloads, silently update
    if (RXPCData and RXPCData.GA) or (addon.guide and addon.guide.farm) or softUpdate then
        return
    end

    addon.comms.PrettyPrint(
                                L"Experience rate change detected, reloading guide for %.2fx",
                            calculatedRate)

    if addon.currentGuide and addon.currentGuide.name then
        addon:LoadGuide(addon.currentGuide, 'onLoad')
    else
        addon.ReloadGuide()
    end
end

function addon.settings:RefreshProfile()
    -- Save Frame positions to previous profile before swapping to new
    addon.settings:SaveFramePositions()

    self.profile = settingsDB.profile
    addon.settings.defaultProfileKey = false

    if loadedProfileKey ~= settingsDB.keys.profile then
        addon.comms.PrettyPrint(
                                    L"Profile changed, Reload UI for settings to take effect")
    end

    if addon.currentGuide and addon.currentGuide.name then
        addon:LoadGuide(addon.currentGuide)
    else
        addon.ReloadGuide()
    end
    addon.UpdateMap()
    addon.RXPFrame.GenerateMenuTable()
    addon.RXPFrame.SetStepFrameAnchor()

    -- Restore frame positions on profile change
    addon.settings:LoadFramePositions()
end

function addon.settings:CopyProfile()
    addon.comms.PrettyPrint(
                                L"Profile changed, Reload UI for settings to take effect")

    if addon.currentGuide and addon.currentGuide.name then
        addon:LoadGuide(addon.currentGuide)
    else
        addon.ReloadGuide()
    end
    addon.UpdateMap()
    addon.RXPFrame.GenerateMenuTable()
    addon.RXPFrame.SetStepFrameAnchor()

    -- Restore frame positions on profile change
    addon.settings:LoadFramePositions()
end

function addon.settings:ResetProfile()
    settingsDB.isResetting = true
    addon.comms.PrettyPrint(
                                L"Profile changed, Reload UI for settings to take effect")

    --resets to the actual defaults, in case the profile is bricked or frames are offscreen
    settingsDBDefaults.profile.framePositions = {
        arrowFrame = {{"TOP","UIParent","TOP",0,0}},
        RXPFrame = {{"LEFT",nil,"LEFT",0,35}},
        activeItemFrame = {{"CENTER","UIParent","CENTER",0,0}},
        activeTargetFrame = {{"CENTER","UIParent","CENTER",0,-50}}
    }
    settingsDBDefaults.profile.frameSizes = {}
    settingsDBDefaults.profile.minimap.minimapPos = 146
    settingsDB.defaults.profile = settingsDBDefaults.profile
    settingsDB:ResetProfile(false, true)
end

function addon.settings:CheckAddonCompatibility()
    if not addon.compatibility or
        not self.profile.enableAddonIncompatibilityCheck then return end

    local a, name

    for i = 1, GetNumAddOns() do
        if IsAddOnLoaded(i) then
            name = GetAddOnInfo(i)

            if addon.compatibility[name] then
                incompatibleAddons[name] = true
                a = addon.compatibility[name]
                addon.comms.PrettyPrint("%s %s %s", name, a.Reason,
                                        a.Recommendation)
            end
        end
    end
end

-- https://wowwiki-archive.fandom.com/wiki/USERAPI_RGBToHex
function addon.settings:RGBToString(r, g, b, a)
    a = a or 1

    return string.format("%02x%02x%02x%02x", a * 255, r * 255, g * 255, b * 255)
end

-- https://wowwiki-archive.fandom.com/wiki/USERAPI_HexToRGB
function addon.settings:HexToRGB(hexString)
    if not hexString then
        return unpack(addon.activeTheme.textColor) -- , 1
    end

    local ahex, rhex, ghex, bhex = hexString:sub(1, 2), hexString:sub(3, 4),
                                   hexString:sub(5, 6), hexString:sub(7, 8)

    if ahex and rhex and ghex and bhex then
        return tonumber(rhex, 16) / 255, tonumber(ghex, 16) / 255,
               tonumber(bhex, 16) / 255 -- , tonumber(ahex or 1, 16) / 255
    else
        return unpack(addon.activeTheme.textColor) -- , 1
    end
end

function addon.settings:LoadTextColors()
    local gtc = addon.guideTextColors
    local p = self.profile
    gtc["RXP_FRIENDLY_"] = p.textFriendlyColor
    gtc["RXP_ENEMY_"] = p.textEnemyColor
    gtc["RXP_LOOT_"] = p.textLootColor
    gtc["RXP_WARN_"] = p.textWarnColor
    gtc["RXP_PICK_"] = p.textPickColor
    gtc["RXP_BUY_"] = p.textBuyColor

    -- Setup reverse lookup
    gtc[gtc.default["RXP_FRIENDLY_"]] = p.textFriendlyColor
    gtc[gtc.default['RXP_ENEMY_']] = p.textEnemyColor
    gtc[gtc.default["RXP_LOOT_"]] = p.textLootColor
    gtc[gtc.default["RXP_WARN_"]] = p.textWarnColor
    gtc[gtc.default["RXP_PICK_"]] = p.textPickColor
    gtc[gtc.default["RXP_BUY_"]] = p.textBuyColor

    -- TODO default to theme, but load order
    -- self:RGBToString(unpack(addon.activeTheme.textColor))
    gtc.default["error"] = {1, 1, 1}
end

function addon.settings:RefreshTextColors()
    self:LoadTextColors()

    if addon.v2:IsEnabled() then
        addon.v2:UpdateGuideWindow()

        if addon.RXPFrame.activeSteps then
            addon.v2.events:Trigger("UpdateActiveSteps", addon.RXPFrame.activeSteps,
                                    addon.player.name)
        end
    end

    if addon.tracker then addon.tracker:UpdateTheme() end
end

function addon.settings:ResetTextColors()
    self.profile.textEnemyColor = addon.guideTextColors.default['RXP_ENEMY_']
    self.profile.textFriendlyColor =
        addon.guideTextColors.default['RXP_FRIENDLY_']
    self.profile.textLootColor = addon.guideTextColors.default['RXP_LOOT_']
    self.profile.textWarnColor = addon.guideTextColors.default['RXP_WARN_']
    self.profile.textPickColor = addon.guideTextColors.default['RXP_PICK_']
    self.profile.textBuyColor = addon.guideTextColors.default['RXP_BUY_']
    self:RefreshTextColors()
end

function addon.settings:DisableTextColors()
    local default = self:RGBToString(unpack(addon.activeTheme.textColor))

    self.profile.textEnemyColor = default
    self.profile.textFriendlyColor = default
    self.profile.textLootColor = default
    self.profile.textWarnColor = default
    self.profile.textPickColor = default
    self.profile.textBuyColor = default
    self:RefreshTextColors()
end

local zhCN = GetLocale() == "zhCN"
local missingTranslationWarning

local AnnounceMissingTranslation = function()
    local message = missingTranslationWarning
    if not message then return end
    addon.comms.PrettyPrint(message)
end

addon:RegisterMessage("RXP_STEP_ACTIVATED",function(self,step)
    if step.missingTranslation then
        missingTranslationWarning =
            fmt(L"Missing translation for step %d (Coming soon)", step.index)
        addon.ScheduleTask(1.5, AnnounceMissingTranslation)
    end
end)

local function FindUnicodeCharacter(text)
    for i = 1,#text do
        if string.byte(text:sub(i,i)) > 127 then
            return true
        end
    end
end

function addon.settings.ReplaceColors(element)
    -- Replace text placeholders
    local function replace(textLine)
        if type(textLine) ~= "string" then return textLine end
        for RXP_ in string.gmatch(textLine, "RXP_[A-Z]+_") do
            textLine = textLine:gsub(RXP_, addon.guideTextColors[RXP_] or
                                         addon.guideTextColors.default["error"])
        end

        -- Replace raw hex values
        for hex in string.gmatch(textLine, "|c(%x%x%x%x%x%x%x%x)") do
            textLine = textLine:gsub(hex, addon.guideTextColors[hex] or
                                         addon.guideTextColors.default["error"])
        end

        textLine = textLine:gsub("\\n","\n")
        return textLine
    end

    local fieldString
    if type(element) == "table" then
        element.textReplaced = element.textReplaced or {}
        for i, field in pairs({"text", "rawtext", "tooltipText", "mapTooltip","title","arrowtext"}) do
            if element.textReplaced[i] then
                element[field] = replace(element.textReplaced[i])
            else
                fieldString = element[field]
                if zhCN and fieldString and element.step and not FindUnicodeCharacter(fieldString) then
                    element.step.missingTranslation = true
                end
                element.textReplaced[i] = fieldString
                element[field] = replace(fieldString)
            end
        end
    else
        return replace(element)
    end

end

local function buildWorldMapMenu()
    local menu = {}

    if addon.VendorTreasures then
        tinsert(menu, {
            text = fmt('%s %s', _G.ENABLE, L("Vendor Treasures")),
            tooltipTitle = L("Enable embedded Cpt. Stadics' Vendor Treasures"),
            icon = "Interface/GossipFrame/VendorGossipIcon.blp",
            arg1 = "toggle",
            checked = function()
                return addon.settings.profile.enableVendorTreasure
            end,
            func = function()
                addon.settings.profile.enableVendorTreasure = not addon.settings
                                                                  .profile
                                                                  .enableVendorTreasure

                addon.VendorTreasures:Setup()
                addon.VendorTreasures.UpdatePins()
            end
        })
    end

    -- Only add padding if specific features added already
    if next(menu) ~= nil then
        tinsert(menu, {text = "", notCheckable = 1, isTitle = 1})
    end

    tinsert(menu, {
        text = _G.GAMEOPTIONS_MENU .. "...",
        notCheckable = 1,
        func = function() addon.settings.OpenSettings() end
    })

    tinsert(menu, {
        text = L("Open Feedback Form"),
        notCheckable = 1,
        func = function() addon.comms.OpenBugReport() end
    })

    tinsert(menu, {
        text = addon.settings.profile.showEnabled and _G.HIDE or _G.SHOW,
        notCheckable = 1,
        func = addon.settings.ToggleActive
    })

    tinsert(menu, {
        text = _G.CLOSE,
        notCheckable = 1,
        func = function(self) self:Hide() end
    })

    return menu
end

function addon.settings:SetupMapButton()
    -- Nothing outside Classic currently
    if addon.game ~= "CLASSIC" then return end

    if self.profile.enableWorldMapButton then
        if self.worldMapButton then
            self.worldMapButton:Show()
            return
        end
    else
        if self.worldMapButton then self.worldMapButton:Hide() end
        return
    end

    if self.worldMapButton then return end

    self.worldMapButton = CreateFrame("Button", "RXP_WMMenuFrame",
                                      _G.WorldMapFrame)

    self.worldMapButton:SetSize(36, 36)
    self.worldMapButton:SetPoint("TOPRIGHT", _G.WorldMapFrame, "TOPRIGHT", -10,
                                 -26)
    self.worldMapButton:SetNormalTexture(addon.GetV1Texture("rxp_logo-64"))
    self.worldMapButton:SetHighlightTexture(
        "Interface/MINIMAP/UI-Minimap-ZoomButton-Highlight", "ADD")

    self.worldMapButton.menuFrame = CreateFrame("Frame", "$parent_MenuFrame",
                                                self.worldMapButton,
                                                "UIDropDownMenuTemplate")
    self.worldMapButton:SetScript("OnClick", function()
        EasyMenu(buildWorldMapMenu(), self.worldMapButton.menuFrame,
                 self.worldMapButton, 0, 0, "MENU")
    end)

    local ref = WorldMapFrame.MaximizeMinimizeFrame and WorldMapFrame.MaximizeMinimizeFrame.MaximizeButton

    local function recalculateMapButton()
        if WorldMapFrame.isMaximized then
            self.worldMapButton:SetSize(36, 36)
            self.worldMapButton:SetPoint("TOPRIGHT", _G.WorldMapFrame,
                                         "TOPRIGHT", -10, -26)
        else
            self.worldMapButton:SetSize(20, 20)
            self.worldMapButton:SetPoint("TOPRIGHT", ref or _G.WorldMapFrameCloseButton, "TOPLEFT", 0, -6)
        end
    end

    -- self.worldMapButton:SetScript("OnShow", recalculateMapButton)
    if ref then
        hooksecurefunc(ref, "Show", recalculateMapButton)
        hooksecurefunc(WorldMapFrame.MaximizeMinimizeFrame.MinimizeButton, "Show",
                    recalculateMapButton)
    end

end

function addon.settings:EnableFramePreviews()

    local currentGuide = addon.currentGuide

    -- Prevent overwriting actual guide if activating multiple times
    if currentGuide.name == fmt("%s Frame Positions", _G.PREVIEW) then
        return
    end

    local nextLine = nil
    if currentGuide.name ~= '' and currentGuide.group ~= '' then
        nextLine = fmt("%s\\%s", currentGuide.group, currentGuide.name)
    end

    local previewsGuideContent = fmt([[
#name %s
step
    #sticky
    #completewith next
    +This is a temporary guide to allow frame positioning, skip all steps to reload the current guide
step
    >> Position Active Targets and Arrow
    .target %s
    .hs >> Position Active Items
    .goto %s,0.0,0.0
step
    +%s
    >>|cRXP_WARN_Skip this step to return%s|r
    ]],
    fmt("%s Frame Positions", _G.PREVIEW),
    addon.player.name,
    GetRealZoneText(),
    fmt(_G.ERR_QUEST_COMPLETE_S, _G.PREVIEW),
    currentGuide.name == "" and '' or fmt(" to %s", nextLine or _G.MAINMENU)
    )

    addon.RegisterGuide(_G.PREVIEW or L("Preview"), previewsGuideContent)

    local guideToLoad = addon.GetGuideTable(_G.PREVIEW, fmt("%s Frame Positions", _G.PREVIEW))

    guideToLoad.next = nextLine

    local loadPreviewGuide = function ()
        addon:LoadGuide(guideToLoad)
    end

    addon:ScheduleTask(loadPreviewGuide)
end

function addon.settings:SaveFramePositions()
    -- If resetting DB, don't save frames on reload
    if settingsDB and settingsDB.isResetting then return end

    if not addon.settings.profile.framePositions then
        addon.settings.profile.framePositions = {}
    end

    if not addon.settings.profile.frameSizes then
        addon.settings.profile.frameSizes = {}
    end

    local point, relativeToFrameOrPoint, relativePointOrX, offsetXOrY, offsetYOrNil

    for frameName, frame in pairs(addon.enabledFrames) do
        if frame.savePosition ~= false then
            if frame.saveSize == false then
                addon.settings.profile.frameSizes[frameName] = nil
            else
                addon.settings.profile.frameSizes[frameName] = frame.GetSavedSize and
                    {frame:GetSavedSize()} or {frame:GetWidth(), frame:GetHeight()}
            end

            addon.settings.profile.framePositions[frameName] = {}

            for i = 1, frame:GetNumPoints() or 0 do
                point, relativeToFrameOrPoint, relativePointOrX, offsetXOrY, offsetYOrNil =
                    frame:GetPoint(i)

                if type(relativeToFrameOrPoint) == "table" then
                    relativeToFrameOrPoint = relativeToFrameOrPoint:GetName()
                end

                addon.settings.profile.framePositions[frameName][i] = {
                    point, relativeToFrameOrPoint, relativePointOrX, offsetXOrY,
                    offsetYOrNil
                }
            end
        end
    end

end

function addon.settings:LoadFramePosition(frameName, frame)
    if frame.savePosition == false then return end

    local p = self.profile
    local positions = p.framePositions and p.framePositions[frameName]

    -- Alpha frame restoration only tracked one point as a string.
    if positions and positions[1] and type(positions[1]) ~= "table" then
        p.framePositions[frameName] = nil
        positions = nil
    end

    if positions then
        frame:ClearAllPoints()
        for i = 1, #positions do
            pcall(frame.SetPoint, frame, unpack(positions[i]))
        end
    end

    if frame.saveSize == false then
        if p.frameSizes then p.frameSizes[frameName] = nil end
    else
        local size = p.frameSizes and p.frameSizes[frameName]
        if frame.RestoreSavedSize then
            frame:RestoreSavedSize(size)
        elseif size then
            frame:SetSize(unpack(size))
        end
    end
end

function addon.settings:LoadFramePositions()
    for frameName, frame in pairs(addon.enabledFrames) do
        self:LoadFramePosition(frameName, frame)
    end

    self:LoadScales()
end

function addon.settings:LoadScales()
    addon.RXPFrame:SetScale(self.profile.windowScale)
    addon.ui.v2.configurator:SetScale(self.profile.windowScale)

    if addon.talents and addon.talents.v2 then
        addon.ui.v2.talents:SetScale(self.profile.talentsV2WindowScale)
    end

    addon.tracker.splits:SetScale(self.profile.levelSplitsScale)

    if addon.arrowFrame then
        addon.arrowFrame:SetSize(32 * self.profile.arrowScale,
                                 32 * self.profile.arrowScale)
    end

    if addon.activeItemWindow then addon.activeItemWindow:SetScale(self.profile.activeItemsScale) end

    addon.targeting:SetScale(self.profile.activeTargetScale)
end

function addon.settings:IsEnabled(...)
    for _, settingName in ipairs({...}) do
        if not self.profile[settingName] then return false end
    end

    return true
end

addon.settings.dungeons = {}

function addon.settings.dungeons:ScoreDungeons()
    if self.dungeonScore and self.dungeonScoreSC then return end
    if not addon.dungeonStats then return end

    self.dungeonScore = {}
    self.dungeonScoreSC = {}

    local score

    for tag, dungeon in pairs(addon.dungeonStats[addon.player.faction]) do
        score = (dungeon.travel or 0) * 0.7 + (dungeon.quest or 0) * 1.2 + (dungeon[addon.player.class] or 0) * 1.4
        self.dungeonScore[tag] = score
        -- print(tag, self.dungeonScore[tag])
    end

    for tag, dungeon in pairs(addon.dungeonStatsSC[addon.player.faction]) do
        score = (dungeon.travel or 0) * 0.7 + (dungeon.quest or 0) * 1.2 + (dungeon[addon.player.class] or 0) * 1.4
        self.dungeonScoreSC[tag] = score
        -- print(tag .. "-SC", self.dungeonScore[tag])
    end

    if addon.player.faction == "Alliance" then
        self.dungeonScore["STOCKS"] = 9
        self.dungeonScoreSC["STOCKS"] = 9
        self.dungeonScore["ULDA"] = 9
        self.dungeonScoreSC["ULDA"] = 9

        if addon.player.class == "PALADIN" or addon.player.class == "WARRIOR" then
            self.dungeonScore["SM"] = 9
            self.dungeonScoreSC["SM"] = 9
        end
    end
end

function addon.settings.dungeons:GetDungeons()
    local dungeons = CopyTable(RXPCData.guideMetaData.enabledDungeons[addon.player.faction] or {})
    local group = addon.currentGuide and addon.currentGuide.group
    if group and addon.currentGuide.disabledungeons then
        return {}
    elseif addon.dungeonOverride[group] then
        for dungeon in pairs(addon.dungeonOverride[group]) do
            dungeons[dungeon] = nil
        end
    end
    if not addon.player.hardcore then
        return dungeons
    end

    local stats = addon.dungeonStats and addon.dungeonStats[addon.player.faction]
    if not stats or not addon.GetDungeonName then return dungeons end

    local fallback = {}
    for tag, dungeonName in pairs(dungeons) do
        fallback[tag] = dungeonName
    end

    local name
    for tag in pairs(stats) do
        if not fallback[tag] then
            name = addon.GetDungeonName(tag)

            if name then
                fallback[tag] = name
            end
        end
    end

    return fallback
end

function addon.settings.dungeons:SetRecommended()
    addon.settings.dungeons:ScoreDungeons()

    if not self.dungeonScore or not self.dungeonScoreSC then return end

    for key, name in pairs(self:GetDungeons()) do
        if (self.dungeonScore[key] or 0) > 7 then
            addon.settings.profile.dungeons[key] = true
        else
            addon.settings.profile.dungeons[key] = false
        end
    end

end

function addon.settings.dungeons:SetAll()
    for key, name in pairs(self:GetDungeons()) do
        addon.settings.profile.dungeons[key] = true
    end
end

function addon.settings.dungeons:SetNone()
    for key, name in pairs(self:GetDungeons()) do
        addon.settings.profile.dungeons[key] = false
    end
end

function addon.settings.dungeons:GetAllEnabledDungeons(group)
    group = group or (addon.currentGuide and addon.currentGuide.group)
    local active = {}
    local locked = {}
    if group and addon.dungeonOverride[group] then
        for dungeon,enabled in pairs(addon.dungeonOverride[group]) do
            if enabled then
                local name = addon.GetDungeonName(dungeon)
                active[dungeon] = name
                locked[dungeon] = true
            end
        end
    end
    for dungeon,name in pairs(addon.settings.dungeons:GetDungeons()) do
        if not active[dungeon] then
            active[dungeon] = name
        end
    end
    return active,locked
end
