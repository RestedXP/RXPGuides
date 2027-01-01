local _, addon = ...

local AceGUI = LibStub("AceGUI-3.0")
local C_Spell = _G.C_Spell
local L
local currentPreview

local treeArt = {
    DRUID = {"DruidBalance", "DruidFeralCombat", "DruidRestoration"},
    HUNTER = {"HunterBeastMastery", "HunterMarksmanship", "HunterSurvival"},
    MAGE = {"MageArcane", "MageFire", "MageFrost"},
    PALADIN = {"PaladinHoly", "PaladinProtection", "PaladinCombat"},
    PRIEST = {"PriestDiscipline", "PriestHoly", "PriestShadow"},
    ROGUE = {"RogueAssassination", "RogueCombat", "RogueSubtlety"},
    SHAMAN = {"ShamanElementalCombat", "ShamanEnhancement", "ShamanRestoration"},
    WARLOCK = {"WarlockCurses", "WarlockSummoning", "WarlockDestruction"},
    WARRIOR = {"WarriorArms", "WarriorFury", "WarriorProtection"}
}

addon.ui.v2.talents = {}

local function getTalentPosition(node) return 52 + (node.column - 1) * 48, 48 + (node.row - 1) * 42 end

local function addTreeTile(panel, art, corner, x, y, width, height, right, bottom)
    local tile = panel:CreateTexture(nil, "ARTWORK")
    tile:SetPoint("TOPLEFT", panel, "TOPLEFT", x, -y)
    tile:SetSize(width, height)
    tile:SetTexture("Interface/TalentFrame/" .. art .. "-" .. corner)
    tile:SetTexCoord(0, right, 0, bottom)
    tile:SetAlpha(0.32)
end

local function addArrowPart(connection, x, y, width, height, rotation)
    local fill = connection:CreateTexture(nil, "ARTWORK")
    fill:SetPoint("CENTER", connection, "TOPLEFT", x, -y)
    fill:SetSize(width, height)

    local edge = connection:CreateTexture(nil, "BACKGROUND")
    edge:SetPoint("CENTER", fill)
    edge:SetSize(width + 1, height + 1)

    if rotation then
        fill:SetRotation(rotation)
        edge:SetRotation(rotation)
    end

    table.insert(connection.parts, {fill = fill, edge = edge})
end

function addon.ui.v2.talents:Setup()
    L = addon.locale.Get
    local window = addon.comms.CreateWindow("", 744, 388)
    window:SetScale(addon.settings.profile.talentsV2WindowScale)
    window:EnableResize(false)
    window:SetLayout("RXPV2CommsWindow")
    window:SetCallback("OnClose", function()
        local popup = addon.comms.confirmation
        if popup and popup:GetUserData("owner") == window then popup:Hide() end

        PlaySound(SOUNDKIT.IG_CHARACTER_INFO_CLOSE)
    end)

    self.widgets = {window = window, panels = {}, buttons = {}, connections = {}, labels = {}}

    self:CreateTrees(window.content)
    self:CreateBuildControls(window.content)
    self:UpdateGuides()
    self:UpdateTheme()
end

function addon.ui.v2.talents:UpdateTheme()
    local widgets = self.widgets
    if not widgets then return end

    local theme = addon.v2:GetTheme()
    local slider = widgets.slider
    widgets.window:UpdateTheme({updateChildren = true})

    local fieldBackground = theme.version == 1 and theme.backgroundColors.inactivePartyTab or
                                theme.backgroundColors.scrollbar

    local headerBottom = CreateColor(unpack(theme.backgroundColors.common))
    local headerTop = CreateColor(unpack(fieldBackground))

    for _, panel in ipairs(widgets.panels) do
        addon.ui.v2:ApplyFrameBackdrop(panel, theme.edge, theme.backgroundColors.common, theme.borderColors.common)
        panel.rxpBackground:SetFrameLevel(panel:GetFrameLevel() - 1)
        panel.header:SetGradient("VERTICAL", headerBottom, headerTop)
    end

    local size, flags
    for _, font in ipairs(widgets.labels) do
        size, flags = select(2, font:GetFont())
        font:SetFont(theme.font, size or 9, flags or "")

        if font == widgets.title or font == widgets.class then
            font:SetTextColor(NORMAL_FONT_COLOR:GetRGB())
        else
            font:SetTextColor(unpack(theme.textColor.common))
        end
    end

    widgets.footer:SetColorTexture(unpack(fieldBackground))

    for _, button in pairs(widgets.buttons) do button.badge:SetColorTexture(unpack(theme.borderColors.common)) end

    for _, connections in pairs(widgets.connections) do
        for _, connection in pairs(connections) do
            for _, part in ipairs(connection.parts) do
                part.edge:SetColorTexture(unpack(theme.backgroundColors.activeStepCheckbox))
                part.fill:SetColorTexture(unpack(theme.textColor.inactivePartyTab))
            end
        end
    end

    addon.ui.v2:ApplyFrameBackdrop(widgets.nextPoint, theme.edge, theme.backgroundColors.guideWindow,
                                   theme.borderColors.common)
    for _, edge in ipairs(widgets.nextPoint.rxpBorder.textures) do
        edge:SetColorTexture(1, 1, 1, 1)
        edge:SetVertexColor(unpack(theme.borderColors.common))
    end
    widgets.nextPoint:SetSize(math.ceil(widgets.nextPoint.label:GetStringWidth()) + 8, 10)

    for _, label in ipairs({slider.label, slider.lowtext, slider.hightext}) do
        label:SetFont(theme.font, 8, "")
        label:SetTextColor(unpack(theme.textColor.common))
    end

    widgets.sliderTrack:SetColorTexture(unpack(theme.borderColors.common))
    slider.slider:GetThumbTexture():SetColorTexture(unpack(theme.backgroundColors.activeStepCheckboxChecked))

    if self:IsShown() then self:Refresh() end
end

function addon.ui.v2.talents:Show()
    local wasShown = self:IsShown()
    addon.talents.v2:Refresh()

    if not self.widgets then
        self:Setup()
    else
        self:UpdateGuides()
    end

    self.widgets.window:Show()
    self:Refresh()

    if not wasShown then PlaySound(SOUNDKIT.IG_CHARACTER_INFO_OPEN) end
end

function addon.ui.v2.talents:Hide() if self.widgets then self.widgets.window:Hide() end end

function addon.ui.v2.talents:SetScale(scale) if self.widgets then self.widgets.window:SetScale(scale) end end

function addon.ui.v2.talents:IsShown() return self.widgets and self.widgets.window:IsShown() or false end

function addon.ui.v2.talents:SetShown(shown)
    if shown then
        self:Show()
    else
        self:Hide()
    end
end

function addon.ui.v2.talents:Refresh(feedback)
    local widgets = self.widgets
    if not widgets then return end

    local preview = addon.talents.v2:GetPreview(nil, widgets.slider:GetValue())
    local group

    for tab, panel in ipairs(widgets.panels) do
        group = preview.groups[tab]

        panel.title:SetText(group and group.displayName or L("Talent tree"))
        panel.icon:SetTexture(group and group.icon or "Interface/Icons/INV_Misc_QuestionMark")
    end

    for key, button in pairs(widgets.buttons) do if not preview.nodes[key] then button:Hide() end end

    local button
    for key, node in pairs(preview.nodes) do
        button = widgets.buttons[key]
        if not button then button = self:CreateTalentButton(key, node) end

        button.icon:SetTexture(node.icon or "Interface/Icons/INV_Misc_QuestionMark")
        button:Show()
    end

    self:UpdateConnections(preview)
    self:UpdatePreview(preview, feedback)
end

function addon.ui.v2.talents:UpdatePreview(preview, feedback)
    local widgets = self.widgets
    preview = preview or addon.talents.v2:GetPreview(nil, widgets.slider:GetValue())
    currentPreview = preview

    self:UpdateSlider(preview)
    widgets.totals:SetText(("%d / %d / %d"):format(unpack(preview.totals)))
    widgets.points:SetText((L("Points left") .. ": %d"):format(preview.unspentPoints))

    local message = next(preview.mismatches) and L("Your learned talents differ from the selected build")

    widgets.status:SetText(
        feedback or preview.error or message or (preview.canApply and L("Talent points not applied")) or "")

    if feedback then
        widgets.status:SetTextColor(unpack(addon.v2:GetTheme().textColor.common))
    elseif preview.error or preview.canApply and not message then
        widgets.status:SetTextColor(RED_FONT_COLOR:GetRGB())
    else
        widgets.status:SetTextColor(NORMAL_FONT_COLOR:GetRGB())
    end

    widgets.apply:SetDisabled(InCombatLockdown() or not preview.canApply)

    self:UpdateTrees(preview, addon.v2:GetTheme())

    local selected = RXPCData.activeTalentGuide
    if widgets.dropdown:GetValue() ~= selected then widgets.dropdown:SetValue(selected) end
end

function addon.ui.v2.talents:UpdateGuides()
    local list, order = {}, {}
    for key, guide in pairs(addon.talents.guides) do
        list[key] = guide.name
        table.insert(order, key)
    end
    table.sort(order, addon.talents.v2.SortGuide)

    self.widgets.dropdown:SetList(list, order)
end

function addon.ui.v2.talents:UpdateSlider(preview)
    local slider = self.widgets.slider
    local remaining = preview.remaining

    slider.label:SetShown(remaining > 1)
    slider.slider:SetShown(remaining > 1)
    if remaining <= 1 then return end

    if slider.max ~= remaining then slider:SetSliderValues(1, remaining, 1) end
    if slider:GetValue() ~= preview.range then slider:SetValue(preview.range) end
end

function addon.ui.v2.talents:UpdateTrees(preview, theme)
    local widgets = self.widgets

    for tab, panel in ipairs(widgets.panels) do panel.points:SetText(("%d / 51"):format(preview.totals[tab])) end

    local nextKey = not next(preview.mismatches) and not preview.error and preview.changes[1]
    local nextButton = widgets.buttons[nextKey]
    if nextButton then
        if select(2, widgets.nextPoint:GetPoint()) ~= nextButton then
            widgets.nextPoint:ClearAllPoints()
            widgets.nextPoint:SetPoint("BOTTOM", nextButton, "TOP", 0, 1)
        end

        widgets.nextPoint:Show()
    else
        widgets.nextPoint:Hide()
    end

    local button, planned, isNext, isLocked
    for key, node in pairs(preview.nodes) do
        button = widgets.buttons[key]
        planned = preview.ranks[key] - node.rank
        isNext = nextKey == key
        isLocked = preview.ranks[key] == 0 and not addon.talents.v2:CanLearnTalent(preview, key)

        button.icon:SetDesaturated(isLocked)

        for _, edge in ipairs(button.rxpBorder.textures) do
            if preview.mismatches[key] then
                edge:SetVertexColor(RED_FONT_COLOR:GetRGB())
            elseif isNext then
                edge:SetVertexColor(NORMAL_FONT_COLOR:GetRGB())
            else
                edge:SetVertexColor(unpack(theme.borderColors.common))
            end
        end

        button.rank:SetText(("%d/%d"):format(node.rank, node.maxRank))
        button.rank:SetTextColor(unpack(theme.textColor.common))

        button.plannedPoints:SetShown(planned > 0)
        button.plannedBadge:SetShown(planned > 0)

        if planned > 0 then
            button.plannedPoints:SetText(planned)
            button.plannedPoints:SetTextColor(unpack(isNext and theme.backgroundColors.common or theme.textColor.common))

            if isNext then
                button.plannedBadge:SetColorTexture(NORMAL_FONT_COLOR:GetRGB())
            else
                button.plannedBadge:SetColorTexture(unpack(theme.backgroundColors.activeStepCheckboxChecked))
            end

            button.plannedBadge:SetAlpha(isNext and 1 or 0.7)
        end
    end
end

function addon.ui.v2.talents:UpdateConnections(preview)
    local connections = self.widgets.connections
    local links

    for key, arrows in pairs(connections) do
        links = preview.nodes[key] and preview.nodes[key].links

        for sourceKey, arrow in pairs(arrows) do
            if not links or not links[sourceKey] or links[sourceKey].visualStyle == Enum.TraitEdgeVisualStyle.None then
                arrow:Hide()
            end
        end
    end

    local source, connection, showArrow
    for key, node in pairs(preview.nodes) do
        for sourceKey, edge in pairs(node.links) do
            source = preview.nodes[sourceKey]
            connections[key] = connections[key] or {}
            connection = connections[key][sourceKey]

            showArrow = edge.visualStyle ~= Enum.TraitEdgeVisualStyle.None and
                            (not source.links[key] or source.links[key].visualStyle == Enum.TraitEdgeVisualStyle.None or
                                sourceKey < key)

            if showArrow and not connection then
                connection = self:CreateConnection(self.widgets.panels[node.tab], source, node)
                connections[key][sourceKey] = connection
            end

            if connection then connection:SetShown(showArrow) end
        end
    end
end

function addon.ui.v2.talents:ConfirmTalents()
    local configID = addon.talents.v2:Refresh()

    local preview = addon.talents.v2:GetPreview(true, self.widgets.slider:GetValue())
    if not preview.canApply then
        self:Refresh()
        return
    end

    local list = AceGUI:Create("RXPV2ScrollFrame")
    list:SetHeight(124)
    list:SetLayout("Table")
    list:SetUserData("table", {columns = {{weight = 1}}, spaceV = 4})
    list:PauseLayout()

    local ranks = {}
    local node, rank

    for _, key in ipairs(preview.changes) do
        node = preview.nodes[key]
        rank = (ranks[key] or node.rank) + 1
        ranks[key] = rank
        list:AddChild(self:CreateConfirmationRow(node, rank))
    end

    list:ResumeLayout()

    addon.comms:ShowConfirmation(L("Apply talents"), nil, L("Apply"), function()
        local message = addon.talents.v2:Apply(preview, configID)
        self:Refresh(message)
    end, {width = 340, list = list, owner = self.widgets.window, confirmRight = true, titleColor = NORMAL_FONT_COLOR})
end

function addon.ui.v2.talents:ShowTalentTooltip(owner, talent, rank, loaded)
    rank = rank or talent.rank
    local descriptionRank = math.max(1, rank)
    local name = talent.name or (talent.spellID and C_Spell.GetSpellName(talent.spellID))
    local description = talent.entryID and C_Traits.GetTraitDescription(talent.entryID, descriptionRank)

    if description == "" then description = nil end

    if not description and talent.spellID then
        description = C_Spell.GetSpellDescription(talent.spellID)
        if description == "" then description = nil end
    end

    GameTooltip:SetOwner(owner, "ANCHOR_CURSOR")
    if not description and not talent.spellID and talent.entryID then
        GameTooltip:SetTraitEntry(talent.entryID, descriptionRank)
        GameTooltip:AddLine(L("Rank %d / %d"):format(rank, talent.maxRank), 1, 1, 1)
        GameTooltip:Show()
        return
    end

    GameTooltip:SetText(name or L("Talent"), 1, 1, 1)
    GameTooltip:AddLine(L("Rank %d / %d"):format(rank, talent.maxRank), 1, 1, 1)
    GameTooltip:AddLine(" ")

    if talent.spellID and C_Spell.IsSpellPassive(talent.spellID) then GameTooltip:AddLine(L("Passive"), 1, 1, 1) end

    if description then GameTooltip:AddLine(description, 1, 0.82, 0, true) end
    GameTooltip:Show()

    if (not name or not description) and talent.spellID and not loaded then
        Spell:CreateFromSpellID(talent.spellID):ContinueOnSpellLoad(function()
            if GameTooltip:IsShown() and GameTooltip:IsOwned(owner) then
                self:ShowTalentTooltip(owner, talent, rank, true)
            end
        end)
    end
end

function addon.ui.v2.talents:CreateLabel(parent, size, point, x, y, text, relativeTo, relativePoint)
    local theme = addon.v2:GetTheme()
    local label = parent:CreateFontString(nil, "OVERLAY")

    label:SetFont(theme.font, size, "")
    label:SetTextColor(unpack(theme.textColor.common))
    label:SetPoint(point, relativeTo or parent, relativePoint or point, x, y)
    label:SetText(text or "")
    table.insert(self.widgets.labels, label)

    return label
end

function addon.ui.v2.talents:CreateTrees(content)
    local widgets = self.widgets

    widgets.window.headerBackground:SetHeight(20)

    local header = CreateFrame("Frame", nil, content)
    header:SetPoint("TOPLEFT", widgets.window.frame, "TOPLEFT")
    header:SetPoint("TOPRIGHT", widgets.window.frame, "TOPRIGHT")
    header:SetHeight(21)
    header:SetFrameLevel(content:GetFrameLevel() + 4)

    local headerIcon = header:CreateTexture(nil, "OVERLAY")
    headerIcon:SetSize(38, 38)
    headerIcon:SetPoint("TOP", header, "TOP", 0, 8)
    headerIcon:SetTexture(addon.ui.v2:GetTexture("rxp-icon-" .. addon.player.class:lower()))

    widgets.title = self:CreateLabel(header, 10, "RIGHT", -10, 0, L("RestedXP Talent Guide"), headerIcon, "LEFT")
    widgets.class = self:CreateLabel(header, 10, "LEFT", 10, 0, addon.player.localeClass .. ":", headerIcon, "RIGHT")
    widgets.totals = self:CreateLabel(header, 10, "LEFT", 3, 0, nil, widgets.class, "RIGHT")
    widgets.points = self:CreateLabel(header, 9, "TOPRIGHT", -20, -6)

    local nextPoint = CreateFrame("Frame", nil, content)
    widgets.nextPoint = nextPoint
    nextPoint:SetFrameLevel(content:GetFrameLevel() + 6)
    nextPoint.label = self:CreateLabel(nextPoint, 8, "CENTER", 0, 0, L("Next skill point"))
    nextPoint:Hide()

    local art = treeArt[addon.player.class]
    local panel
    for tab = 1, 3 do
        panel = CreateFrame("Frame", nil, content)
        panel:SetSize(248, 324)
        panel:SetPoint("TOPLEFT", content, "TOPLEFT", -9 + (tab - 1) * 247, 5)

        panel.header = panel:CreateTexture(nil, "OVERLAY", nil, -1)
        panel.header:SetPoint("TOPLEFT", panel, "TOPLEFT", 1, -1)
        panel.header:SetPoint("TOPRIGHT", panel, "TOPRIGHT", -1, -1)
        panel.header:SetHeight(20)
        panel.header:SetColorTexture(1, 1, 1)

        panel.icon = panel:CreateTexture(nil, "OVERLAY")
        panel.icon:SetSize(16, 16)
        panel.icon:SetPoint("LEFT", panel.header, "LEFT", 6, 0)
        panel.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)

        panel.title = self:CreateLabel(panel, 10, "LEFT", 6, 0, nil, panel.icon, "RIGHT")
        panel.points = self:CreateLabel(panel, 9, "RIGHT", -10, 0, nil, panel.header, "RIGHT")
        widgets.panels[tab] = panel

        if art then
            addTreeTile(panel, art[tab], "TopLeft", 1, 21, 210, 234, 1, 1)
            addTreeTile(panel, art[tab], "TopRight", 211, 21, 36, 234, 44 / 64, 1)
            addTreeTile(panel, art[tab], "BottomLeft", 1, 255, 210, 68, 1, 75 / 128)
            addTreeTile(panel, art[tab], "BottomRight", 211, 255, 36, 68, 44 / 64, 75 / 128)
        end
    end
end

function addon.ui.v2.talents:CreateBuildControls(content)
    local widgets = self.widgets

    local footer = widgets.window.frame.rxpBackground:CreateTexture(nil, "BACKGROUND", nil, 1)
    widgets.footer = footer
    footer:SetPoint("TOPLEFT", widgets.panels[1], "BOTTOMLEFT")
    footer:SetPoint("BOTTOMRIGHT", content, "BOTTOMRIGHT", 9, -9)

    self:CreateLabel(content, 7, "TOPLEFT", 12, -5, L("Select Talent Build"), footer)
    widgets.status = self:CreateLabel(content, 7, "TOPRIGHT", -12, -5, nil, footer)

    local dropdown = AceGUI:Create("RXPV2Dropdown")
    widgets.dropdown = dropdown
    widgets.window:AddChild(dropdown)
    dropdown:ClearAllPoints()
    dropdown:SetPoint("TOPLEFT", footer, "TOPLEFT", 12, -16)
    dropdown:SetWidth(132)
    dropdown:SetHeight(20)
    dropdown:SetPrimary(true)

    dropdown:SetCallback("OnValueChanged", function(_, _, value)
        addon.talents:UpdateSelectedGuide(value)
        self:UpdatePreview()
    end)

    local slider = AceGUI:Create("Slider")
    widgets.slider = slider
    widgets.window:AddChild(slider)
    slider:ClearAllPoints()
    slider:SetPoint("TOP", footer, "TOP", 0, -5)
    slider:SetWidth(196)
    slider:SetHeight(31)
    slider:SetLabel(L("Talent preview range"))

    slider.label:SetHeight(8)
    slider.editbox:Hide()

    slider.slider:SetBackdrop(nil)
    slider.slider:ClearAllPoints()
    slider.slider:SetPoint("BOTTOMLEFT", slider.frame, "BOTTOMLEFT", 20, 0)
    slider.slider:SetPoint("BOTTOMRIGHT", slider.frame, "BOTTOMRIGHT", -20, 0)
    slider.slider:SetHeight(20)

    slider.lowtext:ClearAllPoints()
    slider.lowtext:SetPoint("RIGHT", slider.slider, "LEFT", -5, 0)

    slider.hightext:ClearAllPoints()
    slider.hightext:SetPoint("LEFT", slider.slider, "RIGHT", 5, 0)

    local thumb = slider.slider:GetThumbTexture()
    thumb:SetDrawLayer("OVERLAY")
    thumb:SetSize(12, 12)

    local thumbMask = slider.slider:CreateMaskTexture()
    thumbMask:SetTexture("Interface/CHARACTERFRAME/TempPortraitAlphaMask")
    thumbMask:SetAllPoints(thumb)
    thumb:AddMaskTexture(thumbMask)

    widgets.sliderTrack = slider.slider:CreateTexture(nil, "BACKGROUND")
    widgets.sliderTrack:SetPoint("LEFT", slider.slider, "LEFT")
    widgets.sliderTrack:SetPoint("RIGHT", slider.slider, "RIGHT")
    widgets.sliderTrack:SetHeight(2)

    slider:SetCallback("OnValueChanged", function() self:UpdatePreview() end)

    local apply = AceGUI:Create("RXPV2Button")
    widgets.apply = apply
    widgets.window:AddChild(apply)

    apply:ClearAllPoints()
    apply:SetPoint("TOPRIGHT", footer, "TOPRIGHT", -12, -16)
    apply:SetWidth(122)
    apply:SetHeight(20)
    apply:SetText(L("Apply"))
    apply:SetPrimary(true)
    apply:SetCallback("OnClick", function() self:ConfirmTalents() end)
end

function addon.ui.v2.talents:CreateConfirmationRow(node, rank)
    local name = node.name or (node.spellID and C_Spell.GetSpellName(node.spellID)) or
                     L("Tree %d, row %d, column %d"):format(node.tab, node.row, node.column)
    local row = AceGUI:Create("RXPV2OptionRow")

    row:SetFullWidth(true)
    row:SetHeight(60)
    row:SetImage(node.icon or "Interface/Icons/INV_Misc_QuestionMark", {0.08, 0.92, 0.08, 0.92, inset = true})
    row:SetUserData("talent", node)
    row:SetUserData("rank", rank)

    row:SetCallback("OnEnter", function(this)
        self:ShowTalentTooltip(this.frame, this:GetUserData("talent"), this:GetUserData("rank"))
    end)
    row:SetCallback("OnLeave", function(this) if GameTooltip:IsOwned(this.frame) then GameTooltip:Hide() end end)

    row:SetChoice()
    row:SetLabel(("%s  %d/%d"):format(name, rank, node.maxRank), true)

    return row
end

function addon.ui.v2.talents:CreateTalentButton(key, node)
    local panel = self.widgets.panels[node.tab]
    local frame = CreateFrame("Button", nil, panel)
    local x, y = getTalentPosition(node)

    frame:SetSize(30, 30)
    frame:SetPoint("CENTER", panel, "TOPLEFT", x, -y)
    frame:SetFrameLevel(panel:GetFrameLevel() + 3)

    local theme = addon.v2:GetTheme()
    addon.ui.v2:ApplyFrameBackdrop(frame, theme.edge, theme.backgroundColors.common, theme.borderColors.common)
    frame.rxpBackground:Hide()

    frame.rxpBorder:ClearAllPoints()
    frame.rxpBorder:SetPoint("TOPLEFT", frame, "TOPLEFT", 2, -2)
    frame.rxpBorder:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -2, 2)

    for _, edge in ipairs(frame.rxpBorder.textures) do
        edge:SetColorTexture(1, 1, 1, 1)
        edge:SetVertexColor(1, 1, 1, 1)
    end

    frame.icon = frame:CreateTexture(nil, "ARTWORK")
    frame.icon:SetPoint("TOPLEFT", frame, "TOPLEFT", 2, -2)
    frame.icon:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -2, 2)
    frame.icon:SetTexCoord(0.05, 0.95, 0.05, 0.95)

    frame.badge = frame:CreateTexture(nil, "OVERLAY", nil, -1)
    frame.rank = self:CreateLabel(frame, 9, "BOTTOMRIGHT", -2, 2)
    frame.rank:SetSize(19, 11)
    frame.rank:SetJustifyH("CENTER")
    frame.rank:SetWordWrap(false)
    frame.badge:SetAllPoints(frame.rank)
    frame.badge:SetColorTexture(unpack(theme.borderColors.common))

    frame.plannedBadge = frame:CreateTexture(nil, "OVERLAY", nil, -1)
    frame.plannedPoints = self:CreateLabel(frame, 9, "TOPLEFT", -2, -2, nil, frame, "TOPRIGHT")
    frame.plannedPoints:SetSize(11, 11)
    frame.plannedPoints:SetJustifyH("CENTER")
    frame.plannedBadge:SetAllPoints(frame.plannedPoints)

    frame:SetHighlightTexture("Interface/Buttons/ButtonHilight-Square", "ADD")

    frame:SetScript("OnEnter", function(this)
        if not currentPreview then return end

        local talent = currentPreview.nodes[key]
        if not talent then return end

        addon.ui.v2.talents:ShowTalentTooltip(this, talent, currentPreview.ranks[key])
    end)

    frame:SetScript("OnLeave", function(this) if GameTooltip:IsOwned(this) then GameTooltip:Hide() end end)

    self.widgets.buttons[key] = frame

    return frame
end

function addon.ui.v2.talents:CreateConnection(panel, source, target)
    local connection = CreateFrame("Frame", nil, panel)
    connection:SetAllPoints(panel)
    connection:SetFrameLevel(panel:GetFrameLevel() + 1)
    connection.parts = {}

    local startX, startY = getTalentPosition(source)
    local endX, endY = getTalentPosition(target)
    local vertical = startY ~= endY
    local direction = vertical and endY - startY or endX - startX
    local step = direction > 0 and 1 or -1
    local tipOffset = step * 17

    if vertical and startX ~= endX then
        local bend = startY + step * 21
        addArrowPart(connection, startX, math.floor((startY + bend) / 2), 2, 22)
        startY = bend
        addArrowPart(connection, (startX + endX) / 2, startY, math.abs(endX - startX) + 2, 2)
    end

    if vertical then
        addArrowPart(connection, endX, math.floor((startY + endY) / 2), 2, math.abs(endY - startY))
        addArrowPart(connection, endX - 2, endY - tipOffset, 5, 2, -step * math.pi / 4)
        addArrowPart(connection, endX + 2, endY - tipOffset, 5, 2, step * math.pi / 4)
    else
        addArrowPart(connection, (startX + endX) / 2, endY, math.abs(endX - startX), 2)
        addArrowPart(connection, endX - tipOffset, endY - 2, 5, 2, -step * math.pi / 4)
        addArrowPart(connection, endX - tipOffset, endY + 2, 5, 2, step * math.pi / 4)
    end

    local theme = addon.v2:GetTheme()
    for _, part in ipairs(connection.parts) do
        part.edge:SetColorTexture(unpack(theme.backgroundColors.activeStepCheckbox))
        part.fill:SetColorTexture(unpack(theme.textColor.inactivePartyTab))
    end

    return connection
end
