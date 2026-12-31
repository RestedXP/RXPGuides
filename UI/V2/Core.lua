local addonName, addon = ...

local pairs, assert, type = pairs, assert, type
local min, max, floor, ceil, abs = math.min, math.max, math.floor, math.ceil, math.abs
local CreateFrame, UIParent = CreateFrame, UIParent

-- AceAddon doesn't exist yet
local AceGUI = LibStub("AceGUI-3.0")

addon.ui = {v2 = {}}
addon.v2 = addon.v2 or {}

-- Locale doesn't exist yet
local L

function addon.ui.v2:Initialize()

    -- Locales.lua loads after this file is included
    L = addon.locale.Get

    self:RegisterRXPV2CommsWindow()
    self:RegisterRXPV2MiniFrame()
    self:RegisterRXPV2CommsText()
    self:RegisterRXPV2LevelSplitsColumn()
    self:RegisterRXPV2LevelSplitsRow()
    self:RegisterRXPV2Button()
    self:RegisterRXPV2Dropdown()
    self:RegisterRXPV2SectionHeading()
    self:RegisterRXPV2OptionRow()
    self:RegisterRXPV2CommsEditBox()
    self:RegisterRXPV2LinkBox()
    self:RegisterRXPV2Popup()
    self:RegisterRXPV2ScrollFrame()
    self:RegisterRXPV2GuideStepsItem()
    self:RegisterRXPV2GuideSteps()
    self:RegisterRXPV2GuideWindow()
    self:RegisterRXPV2ActiveStepsFrame()
    self:RegisterRXPV2ActivePartyStepsFrame()
    self:RegisterRXPV2ActiveStepItem()
    self:RegisterRXPV2ActivePartyStepItem()
end

local function updateTheme(this, payload)
    payload = payload or {}

    if payload.scale and this.SetScale then this:SetScale(payload.scale) end

    if this.UpdateSubTheme then this:UpdateSubTheme(payload) end

    if payload.updateChildren then
        for _, child in pairs(this.children or {}) do
            if child.UpdateTheme then
                child:UpdateTheme({updateChildren = true})
            elseif child.children then
                updateTheme(child, {updateChildren = true})
            end
        end
    end
end

addon.ui.v2.UpdateTheme = updateTheme

local function updateScrollBarVisuals(scrollbar, background, theme)
    if theme.version == 1 then
        background:SetColorTexture(unpack(theme.backgroundColors.common))
        scrollbar.ThumbTexture:SetDesaturated(true)
        scrollbar.ThumbTexture:SetVertexColor(unpack(theme.backgroundColors.activeStepCheckboxChecked))

        for _, button in ipairs({scrollbar.ScrollUpButton, scrollbar.ScrollDownButton}) do
            button.Normal:SetDesaturated(true)
            button.Normal:SetVertexColor(unpack(theme.backgroundColors.activeStepCheckboxChecked))
        end
    else
        background:SetColorTexture(unpack(theme.backgroundColors.scrollbar))
        scrollbar.ThumbTexture:SetDesaturated(false)
        scrollbar.ThumbTexture:SetVertexColor(1, 1, 1, 1)

        for _, button in ipairs({scrollbar.ScrollUpButton, scrollbar.ScrollDownButton}) do
            button.Normal:SetDesaturated(false)
            button.Normal:SetVertexColor(1, 1, 1, 1)
        end
    end
end

function addon.ui.v2:RegisterRXPV2CommsWindow()
    local Type, Version = "RXPV2CommsWindow", 1
    if not AceGUI or (AceGUI:GetWidgetVersion(Type) or 0) >= Version then return end

    local methods = {
        ["OnAcquire"] = function(this)
            this.frame:SetParent(UIParent)
            this.frame:SetFrameStrata("DIALOG")
            this.frame:SetFrameLevel(200)
            this:EnableResize(true)
            this:UpdateSubTheme()
            this.title:SetPoint("TOPLEFT", this.frame, "TOPLEFT", 10, -1)
            this:SetTitle("")
            this:ApplyStatus()
        end,

        ["OnRelease"] = function(this)
            this:Hide()
            this:SetScale(1)
            this.status = nil
            wipe(this.localstatus)
        end,

        ["OnWidthSet"] = function(this, width)
            this.content:SetWidth(max(width - 20, 0))
        end,

        ["OnHeightSet"] = function(this, height)
            this.content:SetHeight(max(height - 36, 0))
        end,

        ["Hide"] = function(this) this.frame:Hide() end,

        ["Show"] = function(this)
            this:UpdateSubTheme()
            this.frame:Show()
        end,

        ["EnableResize"] = function(this, enabled)
            this.frame:SetResizable(enabled)
            this.sizer:SetShown(enabled)
        end,

        ["SetTitle"] = function(this, title) this.title:SetText(title or "") end,
        ["SetScale"] = function(this, scale) this.frame:SetScale(scale) end,

        ["SetStatusTable"] = function(this, status)
            assert(type(status) == "table")
            this.status = status
            this:ApplyStatus()
        end,

        ["ApplyStatus"] = function(this)
            local status = this.status or this.localstatus
            this:SetWidth(status.width or 360)
            this:SetHeight(status.height or 200)
            this.frame:ClearAllPoints()
            if status.top and status.left then
                this.frame:SetPoint("TOP", UIParent, "BOTTOM", 0, status.top)
                this.frame:SetPoint("LEFT", UIParent, "LEFT", status.left, 0)
            else
                this.frame:SetPoint("CENTER")
            end
        end,

        ["UpdateTheme"] = updateTheme,

        ["UpdateSubTheme"] = function(this)
            local theme = addon.v2:GetTheme()
            addon.ui.v2:ApplyFrameBackdrop(this.frame, theme.edge, theme.backgroundColors.common,
                                           theme.borderColors.commonEdge)
            addon.ui.v2:AddFrameShadow(this.frame)
            this.title:SetFont(theme.font, 10, "")
            this.title:SetTextColor(unpack(theme.textColor.common))
            this.headerBackground:SetColorTexture(unpack(theme.version == 1 and
                                                          theme.backgroundColors.inactivePartyTab or
                                                          theme.backgroundColors.scrollbar))
        end
    }

    local function Constructor()
        local frameName = ("RXPV2CommsWindow%d"):format(AceGUI:GetNextWidgetNum(Type))
        local frame = CreateFrame("Frame", frameName, UIParent, BackdropTemplateMixin and "BackdropTemplate")
        frame:Hide()
        frame:EnableMouse(true)
        frame:SetMovable(true)
        frame:SetFrameStrata("DIALOG")
        frame:SetFrameLevel(200)
        frame:SetSize(360, 200)
        frame:SetToplevel(true)
        frame:SetScript("OnShow", function(this) this.obj:Fire("OnShow") end)
        frame:SetScript("OnHide", function(this) this.obj:Fire("OnClose") end)
        frame:SetScript("OnMouseDown", function() AceGUI:ClearFocus() end)
        frame:RegisterForDrag("LeftButton")
        frame:SetScript("OnDragStart", function(this) this:StartMoving() end)
        frame:SetScript("OnDragStop", function(this)
            this:StopMovingOrSizing()
            local widget = this.obj
            local status = widget.status or widget.localstatus
            status.top = this:GetTop()
            status.left = this:GetLeft()
        end)

        if frame.SetResizeBounds then
            frame:SetResizeBounds(265, 105)
        else
            frame:SetMinResize(265, 105)
        end

        local theme = addon.v2:GetTheme()
        addon.ui.v2:ApplyFrameBackdrop(frame, theme.edge, theme.backgroundColors.common,
                                       theme.borderColors.commonEdge)
        addon.ui.v2:AddFrameShadow(frame)

        local headerBackground = frame.rxpBackground:CreateTexture(nil, "BACKGROUND", nil, 1)
        headerBackground:SetPoint("TOPLEFT", frame.rxpBackground, "TOPLEFT", 1, -1)
        headerBackground:SetPoint("TOPRIGHT", frame.rxpBackground, "TOPRIGHT", -1, -1)
        headerBackground:SetHeight(18)
        local headerColor = theme.version == 1 and theme.backgroundColors.inactivePartyTab or
                                theme.backgroundColors.scrollbar
        headerBackground:SetColorTexture(unpack(headerColor))

        local closebutton = CreateFrame("Button", nil, frame)
        closebutton:SetFrameLevel(frame:GetFrameLevel() + 3)
        closebutton:SetNormalTexture(addon.ui.v2:GetTexture("rxp-btn-close"))
        closebutton:SetPushedTexture(addon.ui.v2:GetTexture("rxp-btn-close"))
        closebutton:SetHighlightTexture(addon.ui.v2:GetTexture("rxp-btn-close"), "ADD")
        closebutton:SetSize(20, 20)
        closebutton:SetPoint("TOPRIGHT", frame, "TOPRIGHT", 6, 6)

        local title = frame:CreateFontString(nil, "ARTWORK")
        title:SetPoint("RIGHT", closebutton, "LEFT", -4, 0)
        title:SetHeight(18)
        title:SetJustifyH("LEFT")
        title:SetJustifyV("MIDDLE")

        local sizer = CreateFrame("Button", nil, frame)
        sizer:SetSize(12, 12)
        sizer:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -2, 2)
        sizer:SetNormalTexture("Interface/CHATFRAME/UI-ChatIM-SizeGrabber-Up")
        sizer:SetHighlightTexture("Interface/CHATFRAME/UI-ChatIM-SizeGrabber-Highlight", "ADD")
        sizer:SetScript("OnMouseDown", function() frame:StartSizing("BOTTOMRIGHT") end)
        sizer:SetScript("OnMouseUp", function() frame:StopMovingOrSizing() end)

        local content = CreateFrame("Frame", nil, frame)
        content:SetPoint("TOPLEFT", frame, "TOPLEFT", 10, -26)
        content:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -10, 10)

        local widget = {
            localstatus = {},
            closebutton = closebutton,
            content = content,
            frame = frame,
            sizer = sizer,
            title = title,
            headerBackground = headerBackground,
            type = Type
        }
        for method, func in pairs(methods) do widget[method] = func end

        closebutton:SetScript("OnClick", function() widget:Hide() end)
        table.insert(_G.UISpecialFrames, frameName)

        return AceGUI:RegisterAsContainer(widget)
    end

    AceGUI:RegisterLayout(Type, function() end)
    AceGUI:RegisterWidgetType(Type, Constructor, Version)
end

function addon.ui.v2:RegisterRXPV2MiniFrame()
    local Type, Version = "RXPV2MiniFrame", 1
    if not AceGUI or (AceGUI:GetWidgetVersion(Type) or 0) >= Version then return end

    local methods = {
        ["OnAcquire"] = function(this)
            this:SetWidth(160)
            this:SetHeight(50)
            this.title.text:SetFont(addon.v2:GetTheme().font, 9, "")
            this:SetTitle("")
        end,

        ["OnRelease"] = function(this)
            this.hideBackgroundSetting = nil
            this.contextMenu = nil
            this.movingOrSizing = nil
            addon.ui.v2:SetFrameBackdropShown(this.frame, false)
            addon.ui.v2:SetFrameBackdropShown(this.title, false)
        end,

        ["LayoutFinished"] = function(this, _, height)
            if not this.noAutoHeight then this:SetHeight(height or 0) end
        end,

        ["SetScale"] = function(this, scale) this.frame:SetScale(scale) end,
        ["GetHeight"] = function(this) return this.frame:GetHeight() end,
        ["GetAlpha"] = function(this) return this.frame:GetAlpha() end,
        ["SetAlpha"] = function(this, alpha) this.frame:SetAlpha(alpha) end,
        ["StartMoving"] = function(this)
            if addon.settings.profile.lockFrames and not IsAltKeyDown() then return end
            if InCombatLockdown() and this.frame:IsProtected() then return end
            this.frame:StartMoving()
            this.movingOrSizing = true
        end,
        ["StartSizing"] = function(this, point)
            if addon.settings.profile.lockFrames and not IsAltKeyDown() then return end
            if InCombatLockdown() and this.frame:IsProtected() then return end
            this.frame:StartSizing(point)
            this.movingOrSizing = true
            return true
        end,
        ["StopMovingOrSizing"] = function(this)
            if not this.movingOrSizing then return end
            this.movingOrSizing = nil
            if InCombatLockdown() and this.frame:IsProtected() then return end
            this.frame:StopMovingOrSizing()
            addon.settings:SaveFramePositions()
        end,
        ["SetResizeBounds"] = function(this, width, height) addon.SetResizeBounds(this.frame, width, height) end,
        ["Hide"] = function(this) this.frame:Hide() end,
        ["Show"] = function(this) this.frame:Show() end,
        ["SetShown"] = function(this, shown) this.frame:SetShown(shown) end,

        ["SetTitle"] = function(this, label)
            this.title.text:SetText(label or "")
            this.title:SetWidth(this.title.text:GetStringWidth() + 10)
        end,

        ["SetContextMenu"] = function(this, getMenu)
            this.contextMenu = function()
                local options, actions, hideTooltip = getMenu()

                local menu = {
                    {text = _G.GAMEOPTIONS_MENU, hasArrow = true, notCheckable = 1, menuList = options}
                }
                for _, action in ipairs(actions or {}) do menu[#menu + 1] = action end

                menu[#menu + 1] = {
                    text = _G.HIDE,
                    notCheckable = 1,
                    tooltipTitle = hideTooltip,
                    tooltipOnButton = hideTooltip and true,
                    func = function()
                        if InCombatLockdown() and this.frame:IsProtected() then return end

                        this:Hide()
                    end
                }

                menu[#menu + 1] = {
                    text = L("Open Settings"),
                    notCheckable = 1,
                    func = function() addon.settings.OpenSettings() end
                }

                menu[#menu + 1] = {
                    text = L("Close"),
                    notCheckable = 1,
                    func = function() addon:CloseMenu() end
                }

                return menu
            end
        end,

        ["UpdateTheme"] = updateTheme,

        ["UpdateSubTheme"] = function(this)
            local theme = addon.v2:GetTheme()
            local legacyTheme = not addon.v2:IsEnabled() and addon.activeTheme
            local backgroundColor = legacyTheme and legacyTheme.background or theme.backgroundColors.common
            local borderColor = legacyTheme and (legacyTheme.borderColor or legacyTheme.bottomFrameHighlight) or
                                theme.borderColors.commonEdge
            addon.ui.v2:ApplyFrameBackdrop(this.frame, theme.edge, backgroundColor, borderColor)
            addon.ui.v2:AddFrameShadow(this.frame)
            addon.ui.v2:SetFrameBackdropShown(this.frame, not addon.settings.profile[this.hideBackgroundSetting])
            addon.ui.v2:ApplyFrameBackdrop(this.title, theme.edge, backgroundColor, borderColor)
            addon.ui.v2:SetFrameBackdropShown(this.title, true)
            this.title.text:SetFont(theme.font, 9, "")
            this.title.text:SetTextColor(unpack(legacyTheme and legacyTheme.textColor or theme.textColor.title))
            this.title:SetWidth(this.title.text:GetStringWidth() + 10)
        end
    }

    local function Constructor()
        local frameName = Type .. AceGUI:GetNextWidgetNum(Type)
        local frame = CreateFrame("Frame", frameName, UIParent)
        frame:Hide()
        frame:SetClampedToScreen(true)
        frame:EnableMouse(true)
        frame:SetMovable(true)

        local content = CreateFrame("Frame", nil, frame)
        content:SetAllPoints(frame)

        local title = CreateFrame("Frame", "$parent_title", frame)
        title:SetPoint("TOPLEFT", frame, 5, 8)
        title:SetFrameLevel(frame:GetFrameLevel() + 3)
        title:SetHeight(19)
        title:EnableMouse(true)
        title.text = title:CreateFontString(nil, "OVERLAY")
        title.text:SetPoint("CENTER", title)
        title.text:SetJustifyH("CENTER")
        title.text:SetJustifyV("MIDDLE")

        local widget = {frame = frame, content = content, title = title, type = Type}
        for method, func in pairs(methods) do widget[method] = func end

        local function onMouseDown(_, button)
            if button == "LeftButton" then widget:StartMoving() end
        end

        local function onMouseUp(_, button)
            if button == "LeftButton" then widget:StopMovingOrSizing() end

            if button == "RightButton" and widget.contextMenu then
                addon:ShowMenu(widget.contextMenu())
            end
        end
        frame:SetScript("OnMouseDown", onMouseDown)
        frame:SetScript("OnMouseUp", onMouseUp)
        title:SetScript("OnMouseDown", onMouseDown)
        title:SetScript("OnMouseUp", onMouseUp)
        title:RegisterEvent("PLAYER_REGEN_DISABLED")
        title:SetScript("OnEvent", function() widget:StopMovingOrSizing() end)

        return AceGUI:RegisterAsContainer(widget)
    end

    AceGUI:RegisterWidgetType(Type, Constructor, Version)
end

function addon.ui.v2:RegisterRXPV2CommsText()
    local Type, Version = "RXPV2CommsText", 1
    if not AceGUI or (AceGUI:GetWidgetVersion(Type) or 0) >= Version then return end

    local function updateTextHeight(this)
        this.text:SetWidth(max(this.frame:GetWidth(), 0))
        local height = max(ceil(this.text:GetStringHeight()), this.fontSize + 2)
        this:SetHeight(height)
    end

    local methods = {
        ["OnAcquire"] = function(this)
            this.color = nil
            this.fontSize = 9
            this.wordWrap = true
            this.frame:SetAlpha(1)
            this.text:SetJustifyH("LEFT")
            this.text:SetJustifyV("TOP")
            this:UpdateSubTheme()
            this:SetWidth(200)
            this:SetText("")
        end,

        ["OnRelease"] = function(this) this.text:SetText("") end,

        ["OnWidthSet"] = updateTextHeight,

        ["SetText"] = function(this, text)
            this.text:SetText(text or "")
            updateTextHeight(this)
        end,

        ["SetFontSize"] = function(this, size)
            this.fontSize = size
            this:UpdateSubTheme()
        end,

        ["SetColor"] = function(this, color)
            this.color = color
            this.text:SetTextColor(unpack(color or addon.v2:GetTheme().textColor.common))
        end,

        ["SetJustifyH"] = function(this, justify)
            this.text:SetJustifyH(justify)
            updateTextHeight(this)
        end,

        ["SetJustifyV"] = function(this, justify) this.text:SetJustifyV(justify) end,

        ["SetWordWrap"] = function(this, wordWrap)
            this.wordWrap = wordWrap
            this.text:SetWordWrap(wordWrap)
            updateTextHeight(this)
        end,

        ["UpdateTheme"] = updateTheme,

        ["UpdateSubTheme"] = function(this)
            local theme = addon.v2:GetTheme()
            this.text:SetFont(theme.font, this.fontSize, "")
            this.text:SetTextColor(unpack(this.color or theme.textColor.common))
            this.text:SetWordWrap(this.wordWrap)
            updateTextHeight(this)
        end
    }

    local function Constructor()
        local frame = CreateFrame("Frame", nil, UIParent)
        frame:Hide()

        local text = frame:CreateFontString(nil, "ARTWORK")
        text:SetPoint("TOPLEFT")
        text:SetPoint("TOPRIGHT")
        text:SetJustifyH("LEFT")
        text:SetJustifyV("TOP")
        text:SetWordWrap(true)

        local widget = {frame = frame, text = text, type = Type, fontSize = 9}
        for method, func in pairs(methods) do widget[method] = func end

        return AceGUI:RegisterAsWidget(widget)
    end

    AceGUI:RegisterWidgetType(Type, Constructor, Version)
end

function addon.ui.v2:RegisterRXPV2LevelSplitsColumn()
    local Type, Version = "RXPV2LevelSplitsColumn", 1
    if not AceGUI or (AceGUI:GetWidgetVersion(Type) or 0) >= Version then return end

    local methods = {
        ["OnAcquire"] = function(this)
            this.fontSize = 9
            this.color = nil
            this:SetHorizontalInset(0)
            this:UpdateSubTheme()
            this:SetText("")
            this:SetHeight(20)
        end,

        ["OnRelease"] = function(this) this:SetText("") end,

        ["SetText"] = function(this, text)
            this.text:SetText(text or "")
            this:SetHeight(max(20, this.fontSize + 2, this.text:GetStringHeight()))
        end,

        ["SetJustifyH"] = function(this, justify)
            this.text:SetJustifyH(justify)
        end,

        ["SetHorizontalInset"] = function(this, inset)
            this.text:ClearAllPoints()
            this.text:SetPoint("TOPLEFT", this.frame, "TOPLEFT", inset, 0)
            this.text:SetPoint("BOTTOMRIGHT", this.frame, "BOTTOMRIGHT", -inset, 0)
        end,

        ["SetFontSize"] = function(this, size)
            this.fontSize = size
            this:UpdateSubTheme()
        end,

        ["SetColor"] = function(this, color)
            this.color = color
            this.text:SetTextColor(unpack(color or addon.v2:GetTheme().textColor.common))
        end,

        ["UpdateTheme"] = updateTheme,
        ["UpdateSubTheme"] = function(this)
            local theme = addon.v2:GetTheme()
            this.text:SetFont(theme.font, this.fontSize, "")
            this.text:SetTextColor(unpack(this.color or theme.textColor.common))
            this:SetHeight(max(20, this.fontSize + 2, this.text:GetStringHeight()))
        end
    }

    local function Constructor()
        local frame = CreateFrame("Frame", nil, UIParent)
        frame:Hide()

        local text = frame:CreateFontString(nil, "ARTWORK")
        text:SetAllPoints(frame)
        text:SetJustifyH("LEFT")
        text:SetJustifyV("MIDDLE")
        text:SetWordWrap(false)

        local widget = {frame = frame, text = text, type = Type}
        for method, func in pairs(methods) do widget[method] = func end

        return AceGUI:RegisterAsWidget(widget)
    end

    AceGUI:RegisterWidgetType(Type, Constructor, Version)
end

function addon.ui.v2:RegisterRXPV2LevelSplitsRow()
    local Type, Version = "RXPV2LevelSplitsRow", 1
    if not AceGUI or (AceGUI:GetWidgetVersion(Type) or 0) >= Version then return end

    local methods = {
        ["OnAcquire"] = function(this)
            this.leftColumn = AceGUI:Create("RXPV2LevelSplitsColumn")
            this.leftColumn:SetHorizontalInset(4)
            this.leftColumn:SetJustifyH("LEFT")
            this.leftColumn:SetFullWidth(true)

            this.rightColumn = AceGUI:Create("RXPV2LevelSplitsColumn")
            this.rightColumn:SetHorizontalInset(4)
            this.rightColumn:SetJustifyH("RIGHT")
            this.rightColumn:SetFullWidth(true)
            this:SetFullWidth(true)
            this:SetUserData("table", {columns = {{weight = 1}, {weight = 1}}, spaceH = 12})
            this:SetHeight(20)
            this:PauseLayout()
            this:AddChildren(this.leftColumn, this.rightColumn)
            this:ResumeLayout()
        end,

        ["OnRelease"] = function(this)
            this.leftColumn = nil
            this.rightColumn = nil
        end,

        ["OnWidthSet"] = function(this, width)
            this.content:SetWidth(width)
            this.content.width = width
        end,

        ["OnHeightSet"] = function(this, height)
            this.content:SetHeight(height)
            this.content.height = height
        end,

        ["LayoutFinished"] = function(this, width, height)
            this:SetHeight(height or 0)
        end,

        ["SetText"] = function(this, leftText, rightText)
            this.leftColumn:SetText(leftText)
            this.rightColumn:SetText(rightText)
            this:DoLayout()
        end,

        ["SetFontSize"] = function(this, size)
            this.leftColumn:SetFontSize(size)
            this.rightColumn:SetFontSize(size)
            this:DoLayout()
        end,

        ["SetColors"] = function(this, leftColor, rightColor)
            this.leftColumn:SetColor(leftColor)
            this.rightColumn:SetColor(rightColor)
        end,

        ["UpdateTheme"] = updateTheme,

        ["UpdateSubTheme"] = function(this, payload)
            local theme = addon.v2:GetTheme()
            addon.ui.v2:ApplyFrameBackdrop(this.background, theme.edge, theme.backgroundColors.activeStepCheckbox,
                                           theme.borderColors.commonEdge)
            addon.ui.v2:SetFrameBackdropShown(this.background, not addon.settings.profile.hideSplitsBackground)
            this.leftColumn:UpdateSubTheme(payload)
            this.rightColumn:UpdateSubTheme(payload)
        end
    }

    local function Constructor()
        local frame = CreateFrame("Frame", nil, UIParent)
        frame:Hide()
        local background = CreateFrame("Frame", nil, frame)
        background:SetPoint("TOPLEFT", frame, "TOPLEFT", 2, 0)
        background:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -2, 0)
        local content = CreateFrame("Frame", nil, frame)
        content:SetPoint("TOPLEFT")
        content:SetPoint("BOTTOMRIGHT")

        local widget = {frame = frame, content = content, background = background, type = Type}
        for method, func in pairs(methods) do widget[method] = func end

        return AceGUI:RegisterAsContainer(widget)
    end

    AceGUI:RegisterWidgetType(Type, Constructor, Version)
end

function addon.ui.v2:RegisterRXPV2Button()
    local Type, Version = "RXPV2Button", 1
    if not AceGUI or (AceGUI:GetWidgetVersion(Type) or 0) >= Version then return end

    local methods = {
        ["OnAcquire"] = function(this)
            this.frame:SetParent(UIParent)
            this.primary = false
            this.clickSound = nil
            this:SetWidth(200)
            this:SetHeight(24)
            this:SetDisabled(false)
            this:UpdateSubTheme()
            this:SetText()
        end,

        ["OnRelease"] = function(this)
            this:SetText("")
            this.clickSound = nil
            this.frame.rxpBackground:ClearAllPoints()
            this.frame.rxpBackground:SetAllPoints(this.frame)
        end,

        ["OnWidthSet"] = function(this, width) this.text:SetWidth(max(width - 16, 0)) end,

        ["SetText"] = function(this, text) this.text:SetText(text or "") end,

        ["SetDisabled"] = function(this, disabled)
            this.disabled = disabled
            this.frame:SetAlpha(disabled and 0.5 or 1)
            if disabled then
                this.frame:Disable()
            else
                this.frame:Enable()
            end
        end,

        ["SetPrimary"] = function(this, primary)
            this.primary = not not primary
            this:UpdateSubTheme()
        end,

        ["SetClickSound"] = function(this, sound) this.clickSound = sound end,

        ["UpdateTheme"] = updateTheme,

        ["UpdateSubTheme"] = function(this)
            local theme = addon.v2:GetTheme()
            addon.ui.v2:ApplyFrameBackdrop(this.frame, theme.edge,
                                           this.primary and theme.backgroundColors.activeStepCheckboxChecked or
                                               (theme.version == 1 and theme.backgroundColors.inactivePartyTab or
                                                   theme.backgroundColors.guideSelector),
                                           theme.borderColors.commonEdge)
            this.frame.rxpBorder:Hide()
            this.frame:SetHighlightTexture("Interface\\Buttons\\WHITE8X8", "BLEND")
            local highlight = this.frame:GetHighlightTexture()
            highlight:SetVertexColor(unpack(theme.borderColors.commonEdge))
            highlight:SetAlpha(0.2)
            this.text:SetFont(theme.font, 9, "")
            this.text:SetTextColor(unpack(theme.textColor.common))
            this:SetDisabled(this.disabled)
        end
    }

    local function Constructor()
        local frame = CreateFrame("Button", nil, UIParent, BackdropTemplateMixin and "BackdropTemplate")
        frame:Hide()
        frame:EnableMouse(true)
        frame:SetScript("OnClick", function(this, ...)
            AceGUI:ClearFocus()
            if this.obj.clickSound then PlaySound(this.obj.clickSound) end
            this.obj:Fire("OnClick", ...)
        end)
        local text = frame:CreateFontString(nil, "OVERLAY")
        text:SetPoint("TOPLEFT", frame, "TOPLEFT", 15, -1)
        text:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -15, 1)
        text:SetJustifyH("CENTER")
        text:SetJustifyV("MIDDLE")

        local widget = {frame = frame, text = text, type = Type}
        for method, func in pairs(methods) do widget[method] = func end

        return AceGUI:RegisterAsWidget(widget)
    end

    AceGUI:RegisterWidgetType(Type, Constructor, Version)
end

function addon.ui.v2:RegisterRXPV2SectionHeading()
    local Type = "RXPV2SectionHeading"
    AceGUI:RegisterWidgetType(Type, function()
        local frame = CreateFrame("Frame", nil, UIParent)
        local label = frame:CreateFontString(nil, "ARTWORK")
        label:SetPoint("CENTER")

        local left = frame:CreateTexture(nil, "BACKGROUND")
        left:SetHeight(1)
        left:SetPoint("LEFT", 3, 0)
        left:SetPoint("RIGHT", label, "LEFT", -5, 0)

        local right = frame:CreateTexture(nil, "BACKGROUND")
        right:SetHeight(1)
        right:SetPoint("LEFT", label, "RIGHT", 5, 0)
        right:SetPoint("RIGHT", -3, 0)

        return AceGUI:RegisterAsWidget({
            type = Type,
            frame = frame,
            OnAcquire = function(this)
                this:SetHeight(18)
                this:UpdateSubTheme()
                label:SetText("")
            end,
            SetText = function(_, value) label:SetText(value) end,
            UpdateTheme = updateTheme,
            UpdateSubTheme = function()
                local theme = addon.v2:GetTheme()
                label:SetFont(theme.font, addon.v2:GetGuideFontSize(), "")
                label:SetTextColor(unpack(theme.textColor.title))
                left:SetColorTexture(unpack(theme.borderColors.commonEdge))
                right:SetColorTexture(unpack(theme.borderColors.commonEdge))
            end
        })
    end, 1)
end

function addon.ui.v2:RegisterRXPV2OptionRow()
    local Type, Version = "RXPV2OptionRow", 1
    if not AceGUI or (AceGUI:GetWidgetVersion(Type) or 0) >= Version then return end

    local methods = {
        ["OnAcquire"] = function(this)
            this:SetWidth(180)
            this:SetHeight(34)
            this:UpdateSubTheme()

            this.values = nil
            this.settingkey = nil
            this.callback = nil
            this.choiceCallback = nil
            this.toggleCallback = nil
            this.toggleArgument = nil
            this.getValue = nil
            this.setValue = nil
            this.checked = false
            this.updateMouseInput()

            this.checkbg:Show()
            this:SetImage()
            this:SetLabel(nil)

            this:SetTooltip()
            this:SetRecommended(false)
        end,

        ["SetValue"] = function(this, value)
            -- Not initialized
            if not this.values then return end

            if this.setValue then
                this.setValue(this.values, value)
            else
                this.values[this.settingkey] = value
            end

            this:SetChecked(this:GetValue())
        end,

        ["SetChecked"] = function(this, checked)
            this.checked = checked

            this.check:SetShown(checked)
            for _, texture in ipairs(this.checkedFill) do texture:SetShown(checked) end
            this.checkbg.configuratorBackground:SetShown(not checked)
            this.checkbg.rxpBorder:SetShown(not checked)
        end,

        ["GetValue"] = function(this)
            if this.getValue then return this.getValue(this.values) end

            if this.values then return this.values[this.settingkey] end
            return this.checked
        end,

        ["GetChecked"] = function(this) return this.checked end,

        ["ToggleChecked"] = function(this)
            this:SetValue(not this:GetValue())

            if this.callback then return this.callback(this.settingkey, this:GetValue()) end
        end,

        ["SetSetting"] = function(this, values, settingkey, callback, getValue, setValue)
            this.choiceCallback = nil
            this.toggleCallback = nil
            this.toggleArgument = nil
            this.checkbg:Show()

            this.values = values
            this.settingkey = settingkey
            this.callback = callback
            this.getValue = getValue
            this.setValue = setValue

            this:SetChecked(this:GetValue())
            this.updateMouseInput()
        end,

        ["SetToggle"] = function(this, callback, argument)
            this.values = nil
            this.settingkey = nil
            this.callback = nil
            this.choiceCallback = nil
            this.toggleCallback = callback
            this.toggleArgument = argument
            this.getValue = nil
            this.setValue = nil
            this.checkbg:Show()
            this:SetChecked(false)
            this.updateMouseInput()
        end,

        ["SetChoice"] = function(this, callback, tooltip)
            this.toggleCallback = nil
            this.toggleArgument = nil
            this.choiceCallback = callback
            this.checkbg:Hide()
            this.updateMouseInput()

            this:SetTooltip(tooltip)

            this.text:ClearAllPoints()

            if this.image:GetTexture() then
                this.text:SetPoint("LEFT", this.image, "RIGHT", 7, 0)
            else
                this.text:SetPoint("LEFT", this.frame, "LEFT", 5, 0)
            end

            if this.tooltip.rxpTooltipText then
                this.text:SetPoint("RIGHT", this.tooltip, "LEFT", -3, 0)
            else
                this.text:SetPoint("RIGHT", this.frame, "RIGHT", -5, 0)
            end
        end,

        ["SetLabel"] = function(this, label, wrap)
            this.text:SetHeight(wrap and 0 or 16)
            this.text:SetWordWrap(wrap == true)
            this.text:SetText(label)
        end,

        ["GetLabelWidth"] = function(this)
            if this.text.GetUnboundedStringWidth then return this.text:GetUnboundedStringWidth() end
            return this.text:GetStringWidth()
        end,

        ["SetTooltip"] = function(this, text)
            this.tooltip.rxpTooltipText = text or nil

            if this.tooltip.rxpTooltipText then
                this.tooltip:Show()
                this.text:SetPoint("RIGHT", this.tooltip, "LEFT", -3, 0)
            else
                this.tooltip:Hide()
                this.text:SetPoint("RIGHT", this.checkbg, "LEFT", -5, 0)
            end
        end,

        ["SetRecommended"] = function(this, recommended)
            if recommended then
                this.recommendation:SetText(L("Recommended"))
                this.recommendation:Show()
            else
                this.recommendation:Hide()
            end
        end,

        ["SetImage"] = function(this, path, ...)
            local image = this.image
            local inset = select(5, ...) == true

            image:SetTexture(path)
            image:SetShown(path ~= nil)
            image:ClearAllPoints()
            image:SetPoint("LEFT", this.frame, "LEFT", inset and 6 or 2, 0)

            local leftOffset = path and not inset and image:GetWidth() / 2 + 2 or 0
            local background = this.frame.configuratorBackground

            background:ClearAllPoints()
            background:SetPoint("TOPLEFT", this.frame, "TOPLEFT", leftOffset, 0)
            background:SetPoint("BOTTOMRIGHT", this.frame, "BOTTOMRIGHT")

            local border = this.frame.rxpBorder
            local top, bottom, left = unpack(border.textures)

            top:ClearAllPoints()
            top:SetPoint("TOPLEFT", border, "TOPLEFT", leftOffset, 0)
            top:SetPoint("TOPRIGHT", border, "TOPRIGHT")

            bottom:ClearAllPoints()
            bottom:SetPoint("BOTTOMLEFT", border, "BOTTOMLEFT", leftOffset, 0)
            bottom:SetPoint("BOTTOMRIGHT", border, "BOTTOMRIGHT")

            left:ClearAllPoints()
            left:SetPoint("TOPLEFT", border, "TOPLEFT", leftOffset, 0)
            left:SetPoint("BOTTOMLEFT", border, "BOTTOMLEFT", leftOffset, 0)

            this.highlight:ClearAllPoints()
            this.highlight:SetPoint("TOPLEFT", this.frame, "TOPLEFT", leftOffset, 0)
            this.highlight:SetPoint("BOTTOMRIGHT", this.frame, "BOTTOMRIGHT")

            this.text:ClearAllPoints()

            if path then
                this.text:SetPoint("LEFT", image, "RIGHT", 7, 0)
            else
                this.text:SetPoint("LEFT", this.frame, "LEFT", 5, 0)
            end

            this.text:SetPoint("RIGHT", this.tooltip, "LEFT", -3, 0)

            if not image:GetTexture() then return end

            local coordinateCount = select("#", ...)
            if inset then
                local left, right, top, bottom = ...
                image:SetTexCoord(left, right, top, bottom)
            elseif coordinateCount == 4 or coordinateCount == 8 then
                image:SetTexCoord(...)
            else
                image:SetTexCoord(0, 1, 0, 1)
            end
        end,

        ["UpdateTheme"] = updateTheme,

        ["UpdateSubTheme"] = function(this)
            local theme = addon.v2:GetTheme()
            local textColor = theme.textColor.common
            if not addon.v2:IsEnabled() and addon.activeTheme then
                textColor = addon.activeTheme.textColor
            end

            for _, frame in ipairs({this.frame, this.checkbg}) do
                addon.ui.v2:ApplyFrameBackdrop(frame, theme.edge, theme.backgroundColors.common,
                                               theme.borderColors.commonEdge)

                frame.rxpBackground:Hide()
                if not frame.configuratorBackground then
                    frame.configuratorBackground = frame:CreateTexture(nil, "BACKGROUND")
                    frame.configuratorBackground:SetAllPoints()
                end
                frame.configuratorBackground:SetColorTexture(unpack(theme.backgroundColors.common))
            end

            local _, size, flags = this.text:GetFont()
            this.text:SetFont(theme.font, size, flags)
            this.text:SetTextColor(unpack(textColor))
            this.recommendation:SetFont(theme.font, addon.v2:GetGuideFontSize(), "")
            this.recommendation:SetTextColor(unpack(theme.textColor.title))

            this.frame.configuratorBackground:SetColorTexture(unpack(theme.backgroundColors.activeStepCheckbox))
            this.checkbg.configuratorBackground:SetColorTexture(unpack(theme.backgroundColors.activeStepCheckbox))

            local r, g, b, a = this.text:GetTextColor()
            this.checkShort:SetColorTexture(r, g, b, a)
            this.checkLong:SetColorTexture(r, g, b, a)
            for _, texture in ipairs(this.checkedFill) do
                texture:SetVertexColor(unpack(theme.backgroundColors.activeStepCheckboxChecked))
            end
        end
    }

    local function Constructor()
        local frame = CreateFrame("Button", nil, UIParent, BackdropTemplateMixin and "BackdropTemplate")

        frame:EnableMouse(true)
        frame:SetScript("OnEnter", function(this) this.obj:Fire("OnEnter") end)
        frame:SetScript("OnLeave", function(this) this.obj:Fire("OnLeave") end)
        frame:SetScript("OnMouseDown", function() AceGUI:ClearFocus() end)
        frame:SetScript("OnMouseUp", function(this, button)
            if button ~= "LeftButton" then return end

            local widget = this.obj
            if widget.choiceCallback then
                widget.choiceCallback()

                return
            end

            if widget.toggleCallback then
                widget.toggleCallback(widget.toggleArgument)

                return
            end

            if not widget.values then return end

            widget:ToggleChecked()

            widget:Fire("OnValueChanged", widget:GetValue())
        end)

        local image = frame:CreateTexture(nil, "OVERLAY")
        image:SetSize(40, 40)
        image:SetPoint("LEFT", frame, "LEFT", 2, 0)

        local theme = addon.v2:GetTheme()
        local text = frame:CreateFontString(nil, "OVERLAY")
        text:SetFont(theme.font, addon.v2:GetGuideFontSize(), "")
        text:SetJustifyH("LEFT")
        text:SetHeight(16)
        text:SetPoint("LEFT", image, "RIGHT", 7, 0)

        local recommendation = frame:CreateFontString(nil, "OVERLAY")
        recommendation:SetFont(theme.font, addon.v2:GetGuideFontSize(), "")
        recommendation:SetTextColor(0.05, 0.75, 1)
        recommendation:SetPoint("BOTTOMLEFT", text, "TOPLEFT", 0, 2)
        recommendation:SetHeight(12)

        recommendation:Hide()

        local tooltip = CreateFrame("Frame", nil, frame)
        tooltip:SetSize(18, 18)
        tooltip:SetPoint("LEFT", text, "RIGHT", 0, 0)

        tooltip:EnableMouse(true)
        tooltip:SetScript("OnEnter", addon.ui.v2.Button_OnEnter)
        tooltip:SetScript("OnLeave", addon.ui.v2.Button_OnLeave)

        local tooltipIcon = tooltip:CreateTexture(nil, "OVERLAY")
        tooltipIcon:SetSize(14, 14)
        tooltipIcon:SetPoint("CENTER")
        tooltipIcon:SetTexture(addon.ui.v2:GetTexture("setting-help-icon"))

        tooltip:Hide()

        local checkbg = CreateFrame("Frame", nil, frame, BackdropTemplateMixin and "BackdropTemplate")
        checkbg:SetPoint("RIGHT", -11, 0)
        checkbg:SetSize(17, 17)

        tooltip:ClearAllPoints()
        tooltip:SetPoint("RIGHT", checkbg, "LEFT", -5, 0)

        local check = CreateFrame("Frame", nil, checkbg)
        check:SetAllPoints()

        local checkShort = check:CreateTexture(nil, "OVERLAY")
        checkShort:SetSize(3, 1)
        checkShort:SetPoint("CENTER", -2, -1)
        checkShort:SetRotation(-math.pi / 4)

        local checkLong = check:CreateTexture(nil, "OVERLAY")
        checkLong:SetSize(6, 1)
        checkLong:SetPoint("CENTER", 1, 1)
        checkLong:SetRotation(math.pi / 4)

        local checkedFill = {}
        local function createCheckedFill()
            local texture = checkbg:CreateTexture(nil, "ARTWORK")
            texture:SetTexture("Interface/Buttons/WHITE8X8")
            texture:Hide()
            checkedFill[#checkedFill + 1] = texture
            return texture
        end

        local centerHorizontal = createCheckedFill()
        centerHorizontal:SetPoint("TOPLEFT", checkbg, "TOPLEFT", 3, 0)
        centerHorizontal:SetPoint("BOTTOMRIGHT", checkbg, "BOTTOMRIGHT", -3, 0)

        local centerVertical = createCheckedFill()
        centerVertical:SetPoint("TOPLEFT", checkbg, "TOPLEFT", 0, -3)
        centerVertical:SetPoint("BOTTOMRIGHT", checkbg, "BOTTOMRIGHT", 0, 3)

        local corner, mask
        for _, point in ipairs({"TOPLEFT", "TOPRIGHT", "BOTTOMLEFT", "BOTTOMRIGHT"}) do
            corner = createCheckedFill()
            corner:SetSize(6, 6)
            corner:SetPoint(point, checkbg, point)

            mask = checkbg:CreateMaskTexture()
            mask:SetTexture("Interface/CHARACTERFRAME/TempPortraitAlphaMask")
            mask:SetAllPoints(corner)
            corner:AddMaskTexture(mask)
        end

        local highlight = frame:CreateTexture(nil, "HIGHLIGHT")
        highlight:SetTexture(addon.ui.v2:GetTexture("configurator-option-hover"))
        highlight:SetAllPoints(frame)

        local pushedHighlight = frame:CreateTexture(nil, "HIGHLIGHT")
        pushedHighlight:SetTexture(addon.ui.v2:GetTexture("configurator-option-press"))
        pushedHighlight:SetAllPoints(highlight)
        pushedHighlight:SetAlpha(1)
        frame:SetPushedTexture(pushedHighlight)

        local widget = {
            checkbg = checkbg,
            check = check,
            checkedFill = checkedFill,
            text = text,
            recommendation = recommendation,
            tooltip = tooltip,
            highlight = highlight,
            pushedHighlight = pushedHighlight,
            image = image,
            checkShort = checkShort,
            checkLong = checkLong,
            frame = frame,
            type = Type
        }
        widget.updateMouseInput = function()
            frame:EnableMouse(widget.values ~= nil or widget.choiceCallback ~= nil or widget.toggleCallback ~= nil or
                                  next(widget.events) ~= nil)
        end

        for method, func in pairs(methods) do widget[method] = func end
        widget:UpdateTheme()
        image:SetParent(frame.rxpBorder)
        image:SetDrawLayer("OVERLAY")
        recommendation:SetParent(frame.rxpBorder)
        recommendation:SetDrawLayer("OVERLAY")

        return AceGUI:RegisterAsWidget(widget)
    end

    AceGUI:RegisterWidgetType(Type, Constructor, Version)

end

function addon.ui.v2:RegisterRXPV2CommsEditBox()
    local Type, Version = "RXPV2CommsEditBox", 1
    if not AceGUI or (AceGUI:GetWidgetVersion(Type) or 0) >= Version then return end

    local function updateEditBoxLayout(this)
        local width, height = this.frame:GetWidth(), this.frame:GetHeight()
        if width <= 0 or height <= 0 then return end
        this.submitButton:SetWidth(width)

        local hasLabel = this.label:GetText() ~= ""
        if hasLabel then
            this.label:Show()
            this.label:SetWidth(max(width - 4, 0))
        else
            this.label:Hide()
        end

        local labelHeight = hasLabel and ceil(this.label:GetStringHeight()) or 0
        this.scrollFrame:ClearAllPoints()
        this.scrollFrame:SetPoint("TOPLEFT", this.frame, "TOPLEFT", 0,
                                  -(labelHeight + (labelHeight > 0 and 6 or 0)))
        this.scrollFrame:SetPoint("BOTTOMRIGHT", this.frame, "BOTTOMRIGHT",
                                  this.scrollbar:IsShown() and -20 or -4,
                                  this.submitButton.frame:IsShown() and 28 or 0)
    end

    local methods = {
        ["OnAcquire"] = function(this)
            this.readOnly = false
            this.value = ""
            this.submitButton.frame:Hide()
            this.submitButton:SetDisabled(true)
            this.editBox:SetMaxLetters(0)
            this.editBox:SetAutoFocus(false)
            this.editBox:SetScript("OnMouseUp", function(editBox)
                local widget = editBox.obj
                if widget.readOnly then
                    editBox:HighlightText()
                    editBox:SetScript("OnMouseUp", nil)
                end
            end)
            this.scrollFrame:SetVerticalScroll(0)
            this:UpdateSubTheme()
            this.label:SetText("")
            this.settingText = true
            this.editBox:SetText("")
            this.settingText = nil
            this.submitButton:SetText("")
            updateEditBoxLayout(this)
        end,

        ["OnRelease"] = function(this)
            this:ClearFocus()
            this.label:SetText("")
            this.readOnly = false
            this.value = ""
            this.settingText = true
            this.editBox:SetText("")
            this.settingText = nil
            this.submitButton.frame:Hide()
            this.submitButton:SetDisabled(true)
        end,

        ["OnWidthSet"] = updateEditBoxLayout,

        ["OnHeightSet"] = updateEditBoxLayout,

        ["SetLabel"] = function(this, label)
            this.label:SetText(label or "")
            updateEditBoxLayout(this)
        end,

        ["SetText"] = function(this, text)
            this.value = text or ""
            this.settingText = true
            this.editBox:SetText(this.value)
            this.settingText = nil
            this.editBox:SetCursorPosition(0)
            this.scrollFrame:SetVerticalScroll(0)
            if this.submitButton.frame:IsShown() then this.submitButton:SetDisabled(true) end
        end,

        ["SetSubmitButton"] = function(this, text)
            this.submitButton:SetText(text or "")
            this.submitButton.frame:SetShown(not not (text and text ~= ""))
            this.submitButton:SetDisabled(true)
            updateEditBoxLayout(this)
        end,

        ["SetReadOnly"] = function(this, readOnly) this.readOnly = readOnly end,

        ["ClearFocus"] = function(this) this.editBox:ClearFocus() end,

        ["UpdateTheme"] = updateTheme,

        ["UpdateSubTheme"] = function(this)
            local theme = addon.v2:GetTheme()
            this.label:SetFont(theme.font, 9, "")
            this.label:SetTextColor(unpack(theme.textColor.common))
            this.editBox:SetFont(theme.font, 9, "")
            this.editBox:SetTextColor(unpack(theme.textColor.common))
            local fieldBackground = theme.version == 1 and theme.backgroundColors.inactivePartyTab or
                                    theme.backgroundColors.scrollbar
            addon.ui.v2:ApplyFrameBackdrop(this.scrollFrame, theme.edge, fieldBackground,
                                           theme.borderColors.common)
            updateScrollBarVisuals(this.scrollbar, this.scrollbarBackground, theme)
            this.submitButton:UpdateTheme()
            updateEditBoxLayout(this)
        end
    }

    local function Constructor()
        local frame = CreateFrame("Frame", nil, UIParent)
        frame:Hide()

        local label = frame:CreateFontString(nil, "ARTWORK")
        label:SetPoint("TOPLEFT", frame, "TOPLEFT", 0, 0)
        label:SetPoint("TOPRIGHT", frame, "TOPRIGHT", 0, 0)
        label:SetJustifyH("LEFT")
        label:SetJustifyV("TOP")
        label:SetWordWrap(true)

        local scrollFrame = CreateFrame("ScrollFrame", nil, frame)
        scrollFrame:EnableMouseWheel(true)

        local editBox = CreateFrame("EditBox", nil, scrollFrame)
        editBox:SetMultiLine(true)
        editBox:EnableMouse(true)
        editBox:SetAutoFocus(false)
        editBox:SetTextInsets(4, 4, 4, 4)
        editBox:SetAllPoints(scrollFrame)
        scrollFrame:SetScrollChild(editBox)

        local scrollbar = CreateFrame("Slider", nil, frame, "RXPV2ScrollBarTemplate")
        scrollbar:Hide()
        scrollbar:SetOrientation("VERTICAL")
        local scrollbarBackground = scrollbar:CreateTexture(nil, "BACKGROUND")
        scrollbarBackground:SetAllPoints(scrollbar)
        local buttonHeight = scrollbar.ScrollUpButton:GetHeight()
        scrollbar:SetPoint("TOPLEFT", scrollFrame, "TOPRIGHT", 2, -buttonHeight - 1)
        scrollbar:SetPoint("BOTTOMLEFT", scrollFrame, "BOTTOMRIGHT", 2, buttonHeight + 1)
        scrollbar:SetWidth(16)
        scrollbar:SetValueStep(1)
        scrollbar:SetScript("OnValueChanged", function(this, value)
            this.obj.scrollFrame:SetVerticalScroll(value)
        end)

        local submitButton = AceGUI:Create("RXPV2Button")
        submitButton:SetPrimary(true)
        submitButton:SetHeight(24)
        submitButton.frame:SetParent(frame)
        submitButton.frame:ClearAllPoints()
        submitButton.frame:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT")
        submitButton:SetCallback("OnClick", function(this)
            local editBoxWidget = frame.obj
            editBoxWidget.editBox:ClearFocus()
            if not editBoxWidget:Fire("OnEnterPressed", editBoxWidget.editBox:GetText()) then
                this:SetDisabled(true)
            end
        end)

        local widget = {
            frame = frame,
            label = label,
            editBox = editBox,
            scrollFrame = scrollFrame,
            scrollbar = scrollbar,
            scrollbarBackground = scrollbarBackground,
            submitButton = submitButton,
            type = Type
        }
        for method, func in pairs(methods) do widget[method] = func end

        editBox.obj = widget
        scrollbar.obj = widget
        editBox:SetScript("OnTextChanged", function(this, userInput)
            local widget = this.obj
            if widget.readOnly and not widget.settingText and this:GetText() ~= widget.value then
                widget.settingText = true
                this:SetText(widget.value)
                widget.settingText = nil
            elseif not widget.settingText then
                widget.value = this:GetText()
                if userInput and widget.submitButton.frame:IsShown() then widget.submitButton:SetDisabled(false) end
            end
        end)
        editBox:SetScript("OnEditFocusGained", function(this)
            AceGUI:SetFocus(this.obj)
            this.obj:Fire("OnEditFocusGained")
        end)
        editBox:SetScript("OnEscapePressed", function(this) this:ClearFocus() end)
        editBox:SetScript("OnCursorChanged", function(this, _, y, _, cursorHeight)
            local scrollFrame = this.obj.scrollFrame
            y = -y
            local offset = scrollFrame:GetVerticalScroll()
            if y < offset then
                scrollFrame:SetVerticalScroll(y)
            else
                y = y + (cursorHeight or 0) - scrollFrame:GetHeight()
                if y > offset then scrollFrame:SetVerticalScroll(y) end
            end
        end)
        scrollFrame:SetScript("OnMouseWheel", function(this, delta)
            local nextScroll = this:GetVerticalScroll() - delta * 24
            this:SetVerticalScroll(min(max(nextScroll, 0), this:GetVerticalScrollRange()))
        end)

        scrollFrame.obj = widget
        scrollFrame:SetScript("OnSizeChanged", function(this, width)
            this.obj.editBox:SetWidth(width)
        end)
        scrollFrame:HookScript("OnVerticalScroll", function(this, offset)
            local widget = this.obj
            local editBox = widget.editBox
            editBox:SetHitRectInsets(0, 0, offset, editBox:GetHeight() - offset - this:GetHeight())
            widget.scrollbar:SetValue(offset)
        end)
        local function updateScrollRange(this, _, range)
            local widget = this.obj
            local scrollbar = widget.scrollbar
            range = max(range or this:GetVerticalScrollRange(), 0)
            local showScrollbar = range > 0
            if scrollbar:IsShown() ~= showScrollbar then
                scrollbar:SetShown(showScrollbar)
                updateEditBoxLayout(widget)
            end

            scrollbar:SetMinMaxValues(0, range)
            if this:GetVerticalScroll() > range then this:SetVerticalScroll(range) end
            scrollbar:SetValue(this:GetVerticalScroll())
        end
        scrollFrame:HookScript("OnScrollRangeChanged", updateScrollRange)
        scrollFrame:SetScript("OnShow", function(this)
            this:UpdateScrollChildRect()
            updateScrollRange(this)
        end)
        return AceGUI:RegisterAsWidget(widget)
    end

    AceGUI:RegisterWidgetType(Type, Constructor, Version)
end

function addon.ui.v2:RegisterRXPV2LinkBox()
    local Type, Version = "RXPV2LinkBox", 1
    if not AceGUI or (AceGUI:GetWidgetVersion(Type) or 0) >= Version then return end

    local methods = {
        ["OnAcquire"] = function(this)
            this:UpdateSubTheme()
            this.label:SetText("")
            this:SetURL("")
            this:SetWidth(200)
            this:SetHeight(42)
        end,

        ["OnRelease"] = function(this)
            this:ClearFocus()
            this.label:SetText("")
            this:SetURL("")
        end,

        ["SetLabel"] = function(this, label) this.label:SetText(label or "") end,

        ["SetURL"] = function(this, url)
            this.url = url or ""
            this.editBox:SetText(this.url)
            this.editBox:SetCursorPosition(0)
        end,

        ["SetFocus"] = function(this) this.editBox:SetFocus() end,

        ["HighlightText"] = function(this) this.editBox:HighlightText() end,

        ["ClearFocus"] = function(this) this.editBox:ClearFocus() end,

        ["UpdateTheme"] = updateTheme,

        ["UpdateSubTheme"] = function(this)
            local theme = addon.v2:GetTheme()
            this.label:SetFont(theme.font, 9, "")
            this.label:SetTextColor(unpack(theme.textColor.common))
            this.editBox:SetFont(theme.font, 9, "")
            this.editBox:SetTextColor(unpack(theme.textColor.common))
            addon.ui.v2:ApplyFrameBackdrop(this.editBox, theme.edge,
                                           theme.version == 1 and theme.backgroundColors.inactivePartyTab or
                                               theme.backgroundColors.scrollbar,
                                           theme.borderColors.common)
        end
    }

    local function Constructor()
        local frame = CreateFrame("Frame", nil, UIParent)
        frame:Hide()

        local label = frame:CreateFontString(nil, "ARTWORK")
        label:SetPoint("TOPLEFT", frame, "TOPLEFT", 0, 0)
        label:SetPoint("TOPRIGHT", frame, "TOPRIGHT", 0, 0)
        label:SetHeight(12)
        label:SetJustifyH("LEFT")
        label:SetJustifyV("MIDDLE")
        label:SetWordWrap(false)

        local editBox = CreateFrame("EditBox", nil, frame, BackdropTemplateMixin and "BackdropTemplate")
        editBox:SetPoint("TOPLEFT", label, "BOTTOMLEFT", 0, -2)
        editBox:SetPoint("TOPRIGHT", label, "BOTTOMRIGHT", 0, -2)
        editBox:SetHeight(22)
        editBox:SetAutoFocus(false)
        editBox:SetMaxLetters(0)
        editBox:SetTextInsets(4, 4, 3, 3)
        editBox:EnableMouse(true)
        editBox:SetScript("OnTextChanged", function(this)
            local widget = this.obj
            if this:GetText() == widget.url then return end
            this:SetText(widget.url)
            this:HighlightText()
        end)
        editBox:SetScript("OnMouseUp", function(this) this:HighlightText() end)
        editBox:SetScript("OnEditFocusGained", function(this)
            AceGUI:SetFocus(this.obj)
            this.obj:Fire("OnEditFocusGained")
        end)
        editBox:SetScript("OnEnterPressed", function(this)
            this:ClearFocus()
            this.obj:Fire("OnEnterPressed")
        end)
        editBox:SetScript("OnEscapePressed", function(this) this:ClearFocus() end)

        local widget = {frame = frame, label = label, editBox = editBox, type = Type}
        for method, func in pairs(methods) do widget[method] = func end
        editBox.obj = widget
        return AceGUI:RegisterAsWidget(widget)
    end

    AceGUI:RegisterWidgetType(Type, Constructor, Version)
end

function addon.ui.v2:RegisterRXPV2Popup()
    local Type, Version = "RXPV2Popup", 1
    if not AceGUI or (AceGUI:GetWidgetVersion(Type) or 0) >= Version then

        return
    end

    local methods = {
        ["OnAcquire"] = function(this)
            this.frame:SetParent(UIParent)
            this.frame:SetFrameStrata("DIALOG")
            this.frame:SetFrameLevel(200)
            this:SetWidth(320)
            this:SetHeight(126)
            this:UpdateSubTheme()
            this:SetTitle()
            this:SetMessage()
            this:SetButton(1)
            this:SetButton(2)
            this:ApplyStatus()
        end,

        ["OnRelease"] = function(this)
            this:Hide()
            if this.list then
                this.list:Release()
                this.list = nil
            end
            this.titleColor = nil
            this.status = nil
            wipe(this.localstatus)
            this.buttonCallbacks = {}
        end,

        ["OnWidthSet"] = function(this, width)
            local buttonWidth = math.max((width - 36) / 2, 1)
            this.buttons[1]:SetWidth(buttonWidth)
            this.buttons[2]:SetWidth(buttonWidth)
        end,

        ["OnHeightSet"] = function(this, height)
            this.message:SetHeight(math.max(height - 70, 1))
        end,

        ["Hide"] = function(this)
            this.frame:Hide()
        end,

        ["Show"] = function(this)
            this:UpdateSubTheme()
            this.frame:Show()
        end,

        ["UpdateTheme"] = updateTheme,

        ["UpdateSubTheme"] = function(this)
            local theme = addon.v2:GetTheme()

            addon.ui.v2:ApplyFrameBackdrop(this.frame, theme.edge, theme.backgroundColors.common,
                                           theme.borderColors.commonEdge)
            addon.ui.v2:AddFrameShadow(this.frame)
            this.title:SetFont(theme.font, 10, "")
            if this.titleColor then
                this.title:SetTextColor(this.titleColor:GetRGB())
            else
                this.title:SetTextColor(unpack(theme.textColor.title))
            end
            this.message:SetFont(theme.font, 9, "")
            this.message:SetTextColor(unpack(theme.textColor.common))
            for _, button in ipairs(this.buttons) do
                addon.ui.v2:ApplyFrameBackdrop(button, theme.edge,
                                               theme.backgroundColors.inactivePartyTab,
                                               theme.borderColors.commonEdge)
                button:SetHighlightTexture("Interface\\Buttons\\WHITE8X8", "BLEND")
                button:GetHighlightTexture():SetVertexColor(unpack(theme.borderColors.commonEdge))
                button:GetHighlightTexture():SetAlpha(0.2)
                button.text:SetFont(theme.font, 9, "")
                button.text:SetTextColor(unpack(theme.textColor.common))
            end
        end,

        ["SetTitle"] = function(this, title, color)
            this.titleColor = color
            this.title:SetText(title or "")
            if color then
                this.title:SetTextColor(color:GetRGB())
            else
                this.title:SetTextColor(unpack(addon.v2:GetTheme().textColor.title))
            end
        end,

        ["SetMessage"] = function(this, message)
            this.message:SetText(message or "")
        end,

        ["SetList"] = function(this, list)
            this.list = list
            list.frame:SetParent(this.frame)

            local listOffset = this.message:GetText() ~= "" and 43 + math.ceil(this.message:GetStringHeight()) or 30
            list:ClearAllPoints()
            list:SetPoint("TOP", this.frame, "TOP", 0, -listOffset)
            list:SetWidth(this.frame:GetWidth() - 24)

            list:DoLayout()
            list:SetHeight(math.min(list:GetHeight(), list:GetContentHeight()))

            list:ScrollToOffset(0)
            list:Show()
            this:SetHeight(list:GetHeight() + 46 + listOffset)
        end,

        ["SetButton"] = function(this, index, text, callback)
            local button = this.buttons[index]
            if not button then return end

            this.buttonCallbacks[index] = callback
            button.text:SetText(text or "")
            button:SetShown(text ~= nil)
        end,

        ["SetStatusTable"] = function(this, status)
            assert(type(status) == "table")
            this.status = status
            this:ApplyStatus()
        end,

        ["ApplyStatus"] = function(this)
            local status = this.status or this.localstatus
            this:SetWidth(status.width or 320)
            this:SetHeight(status.height or 126)
            this.frame:ClearAllPoints()
            if status.top and status.left then
                this.frame:SetPoint("TOP", UIParent, "BOTTOM", 0, status.top)
                this.frame:SetPoint("LEFT", UIParent, "LEFT", status.left, 0)
            else
                this.frame:SetPoint("CENTER")
            end
        end
    }

    local function Constructor()
        local frameName = ("%s%d"):format(Type, AceGUI:GetNextWidgetNum(Type))
        local frame = CreateFrame("Frame", frameName, UIParent)
        frame:Hide()
        frame:EnableMouse(true)
        frame:SetMovable(true)
        frame:SetFrameStrata("DIALOG")
        frame:SetFrameLevel(200)
        frame:SetSize(320, 126)
        frame:SetToplevel(true)
        frame:SetScript("OnHide", function(this) this.obj:Fire("OnClose") end)
        frame:SetScript("OnMouseDown", function() AceGUI:ClearFocus() end)
        frame:RegisterForDrag("LeftButton")
        frame:SetScript("OnDragStart", function(this) this:StartMoving() end)
        frame:SetScript("OnDragStop", function(this)
            this:StopMovingOrSizing()
            local widget = this.obj
            local status = widget.status or widget.localstatus
            status.top = this:GetTop()
            status.left = this:GetLeft()
        end)

        local closebutton = CreateFrame("Button", nil, frame)
        closebutton:SetFrameLevel(frame:GetFrameLevel() + 3)
        closebutton:SetNormalTexture(addon.ui.v2:GetTexture("rxp-btn-close"))
        closebutton:SetPushedTexture(addon.ui.v2:GetTexture("rxp-btn-close"))
        closebutton:SetHighlightTexture(addon.ui.v2:GetTexture("rxp-btn-close"), "ADD")
        closebutton:SetSize(20, 20)
        closebutton:SetPoint("TOPRIGHT", frame, "TOPRIGHT", 6, 6)

        local title = frame:CreateFontString(nil, "ARTWORK")
        title:SetPoint("TOP", frame, "TOP", 0, -9)

        local message = frame:CreateFontString(nil, "ARTWORK")
        message:SetPoint("TOPLEFT", frame, "TOPLEFT", 14, -35)
        message:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -14, -35)
        message:SetJustifyH("LEFT")
        message:SetJustifyV("TOP")
        message:SetWordWrap(true)

        local buttons = {}
        local button
        for index = 1, 2 do
            button = CreateFrame("Button", nil, frame)
            button:SetHeight(24)
            button:SetHighlightTexture("Interface\\Buttons\\WHITE8X8", "BLEND")

            button.text = button:CreateFontString(nil, "OVERLAY")
            button.text:SetPoint("TOPLEFT", button, "TOPLEFT", 8, -1)
            button.text:SetPoint("BOTTOMRIGHT", button, "BOTTOMRIGHT", -8, 1)
            button.text:SetJustifyH("CENTER")
            button.text:SetJustifyV("MIDDLE")
            if index == 1 then
                button:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", 12, 12)
            else
                button:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -12, 12)
            end
            button.index = index
            buttons[index] = button
        end

        local widget = {
            localstatus = {},
            buttonCallbacks = {},
            buttons = buttons,
            frame = frame,
            title = title,
            message = message,
            type = Type
        }
        for method, func in pairs(methods) do widget[method] = func end

        for _, button in ipairs(buttons) do
            button:SetScript("OnClick", function(this)
                local callback = widget.buttonCallbacks[this.index]
                if callback then callback() end
            end)
        end
        closebutton:SetScript("OnClick", function() widget:Hide() end)
        table.insert(_G.UISpecialFrames, frameName)

        return AceGUI:RegisterAsWidget(widget)
    end

    AceGUI:RegisterWidgetType(Type, Constructor, Version)
end

function addon.ui.v2:RegisterRXPV2Dropdown()
    local Type, Version = "RXPV2Dropdown", 1
    if not AceGUI or (AceGUI:GetWidgetVersion(Type) or 0) >= Version then return end

    local methods = {
        ["OnAcquire"] = function(this)
            this.primary = false
            this.dropdown = AceGUI:Create("Dropdown")
            local dropdown = this.dropdown
            dropdown.frame:SetParent(this.frame)
            dropdown:ClearAllPoints()
            dropdown:SetPoint("TOPLEFT", this.frame, "TOPLEFT")
            dropdown:SetPoint("BOTTOMRIGHT", this.frame, "BOTTOMRIGHT")
            dropdown.label:Hide()

            local dropdownName = dropdown.dropdown:GetName()
            _G[dropdownName .. "Left"]:Hide()
            _G[dropdownName .. "Middle"]:Hide()
            _G[dropdownName .. "Right"]:Hide()

            dropdown.button:ClearAllPoints()
            dropdown.button:SetPoint("TOPRIGHT", dropdown.frame, "TOPRIGHT")

            dropdown.text:ClearAllPoints()
            dropdown.text:SetPoint("LEFT", dropdown.frame, "LEFT", 8, 0)
            dropdown.text:SetPoint("RIGHT", dropdown.button, "LEFT", -4, 0)
            dropdown.text:SetJustifyH("LEFT")

            dropdown:SetCallback("OnValueChanged", function(_, event, ...)
                this:Fire(event, ...)
            end)
            dropdown:SetCallback("OnOpened", function() this:UpdateSubTheme() end)

            this:SetWidth(180)
            this:SetHeight(24)
            this:UpdateSubTheme()
            dropdown.frame:Show()
        end,

        ["OnRelease"] = function(this)
            AceGUI:Release(this.dropdown)
            this.dropdown = nil
        end,

        ["OnWidthSet"] = function(this, width) this.dropdown:SetWidth(width) end,

        ["OnHeightSet"] = function(this, height)
            this.dropdown:SetHeight(height)
            this.dropdown.button:SetSize(height, height)
        end,

        ["SetList"] = function(this, ...) this.dropdown:SetList(...) end,
        ["SetValue"] = function(this, value) this.dropdown:SetValue(value) end,
        ["GetValue"] = function(this) return this.dropdown:GetValue() end,
        ["GetText"] = function(this) return this.dropdown.text:GetText() end,
        ["SetDisabled"] = function(this, disabled) this.dropdown:SetDisabled(disabled) end,

        ["SetPrimary"] = function(this, primary)
            this.primary = primary
            this:UpdateSubTheme()
        end,

        ["UpdateTheme"] = updateTheme,

        ["UpdateSubTheme"] = function(this)
            local theme = addon.v2:GetTheme()
            local dropdown = this.dropdown

            dropdown.text:SetFont(theme.font, 9, "")
            dropdown.text:SetTextColor(unpack(theme.textColor.common))
            addon.ui.v2:ApplyFrameBackdrop(this.frame, theme.edge,
                theme.version == 1 and theme.backgroundColors.inactivePartyTab or theme.backgroundColors.scrollbar,
                theme.borderColors.common)

            local pullout = dropdown.pullout
            if not pullout then return end

            local frame = pullout.frame
            local button = dropdown.button

            if not button.rxpDropdownBackground then
                button.rxpDropdownBackground = button:CreateTexture(nil, "BACKGROUND")
                button.rxpDropdownBackground:SetAllPoints(button)

                local chevron = addon.ui.v2:GetTexture("dropdown-chevron")
                button:SetNormalTexture(chevron)
                button:SetPushedTexture(chevron)
                button:SetDisabledTexture(chevron)
                button:SetHighlightTexture("Interface\\Buttons\\WHITE8X8", "BLEND")

                for _, texture in ipairs({button:GetNormalTexture(), button:GetPushedTexture(),
                                         button:GetDisabledTexture(), button:GetHighlightTexture()}) do
                    texture:SetAllPoints(button)
                    texture:SetTexCoord(0, 1, 0, 1)
                end
            end

            local buttonColor = theme.version == 1 and theme.backgroundColors.inactivePartyTab or
                theme.backgroundColors.guideSelector
            if this.primary then buttonColor = theme.backgroundColors.activeStepCheckboxChecked end

            button.rxpDropdownBackground:SetColorTexture(unpack(buttonColor))
            local highlight = button:GetHighlightTexture()
            highlight:SetVertexColor(unpack(theme.borderColors.commonEdge))
            highlight:SetAlpha(0.2)

            frame:SetBackdrop(nil)
            addon.ui.v2:ApplyFrameBackdrop(frame, theme.edge, theme.backgroundColors.common,
                                    theme.borderColors.commonEdge)
            frame.rxpBackground:Hide()
            if not pullout.rxpV2Background then
                pullout.rxpV2Background = frame:CreateTexture(nil, "BACKGROUND")
                pullout.rxpV2Background:SetAllPoints(frame)
            end
            pullout.rxpV2Background:SetColorTexture(unpack(theme.backgroundColors.common))
            addon.ui.v2:AddFrameShadow(frame)

            local slider = pullout.rxpV2Slider
            if not slider then
                pullout.slider:Hide()
                slider = CreateFrame("Slider", nil, pullout.scrollFrame, "RXPV2ScrollBarTemplate")
                slider:SetOrientation("VERTICAL")

                local buttonHeight = slider.ScrollUpButton:GetHeight()
                slider:SetPoint("TOPLEFT", pullout.scrollFrame, "TOPRIGHT", -16, -buttonHeight - 1)
                slider:SetPoint("BOTTOMLEFT", pullout.scrollFrame, "BOTTOMRIGHT", -16, buttonHeight + 1)

                slider:SetHitRectInsets(0, 0, -10, 0)
                slider:SetFrameStrata("FULLSCREEN_DIALOG")
                slider:SetWidth(16)
                slider:SetMinMaxValues(0, 1000)
                slider:SetValueStep(1)
                slider:SetValue(pullout.scrollStatus.scrollvalue or 0)
                slider:SetScript("OnValueChanged", function(this, value) pullout:SetScroll(value) end)

                slider.obj = pullout
                pullout.rxpV2Slider = slider
                pullout.slider = slider
            end

            if not pullout.rxpV2SliderBackground then
                pullout.rxpV2SliderBackground = slider:CreateTexture(nil, "BACKGROUND")
                pullout.rxpV2SliderBackground:SetAllPoints(slider)
            end
            updateScrollBarVisuals(slider, pullout.rxpV2SliderBackground, theme)

            for _, item in ipairs(pullout.items) do
                item.text:SetFont(theme.font, addon.v2:GetGuideFontSize(), "")
                item.text:SetTextColor(unpack(theme.textColor.common))
                item.highlight:ClearAllPoints()
                item.highlight:SetAllPoints(item.frame)
                item.highlight:SetColorTexture(unpack(theme.borderColors.common))
                item.highlight:SetBlendMode("BLEND")

                if item.check then
                    item.check:SetVertexColor(unpack(theme.backgroundColors.activeStepCheckboxChecked))
                end

                if item.sub then
                    item.sub:SetVertexColor(unpack(theme.textColor.common))
                end
            end

            pullout:FixScroll()
        end
    }

    local function Constructor()
        local frame = CreateFrame("Frame", nil, UIParent)
        frame:Hide()
        local widget = {frame = frame, type = Type}
        for method, func in pairs(methods) do widget[method] = func end
        return AceGUI:RegisterAsWidget(widget)
    end

    AceGUI:RegisterWidgetType(Type, Constructor, Version)
end

function addon.ui.v2:SetFrameBackdropShown(frame, shown)
    if frame.rxpBackground then frame.rxpBackground:SetShown(shown) end
    if frame.rxpBorder then frame.rxpBorder:SetShown(shown) end
    if frame.rxpShadow then frame.rxpShadow:SetShown(shown) end
end

local function updateFrameBackgroundVisibility(this, payload)
    if not payload or payload.hideBackground == nil then return end

    local shown = not payload.hideBackground
    addon.ui.v2:SetFrameBackdropShown(this.frame, shown)
end

local function updatePartyFrameBackgroundVisibility(this, payload)
    if not payload or payload.hideBackground == nil then return end

    updateFrameBackgroundVisibility(this, payload)

    local shown = not payload.hideBackground
    this.closebutton:SetShown(shown)
    this.footer:SetShown(shown)
    this.sizer:SetShown(shown)

    for _, tab in pairs(this.tabButtons or {}) do tab:SetShown(not not tab.rxpPlayer) end
end

local function setTextureGroupColor(group, color)
    for _, texture in ipairs(group.textures) do texture:SetVertexColor(unpack(color)) end
end

function addon.ui.v2:ApplyFrameBackdrop(frame, edge, backgroundColor, borderColor)
    local path = edge.edgeFile
    local size = edge.edgeSize
    local texCoords = edge.texCoords

    local function setBorderTexture(texture, key)
        texture:SetTexture(path)
        texture:SetTexCoord(unpack(texCoords[key]))
    end

    if not frame.rxpBackground then
        local background = CreateFrame("Frame", nil, frame)
        background:SetAllPoints(frame)
        background:SetFrameLevel(frame:GetFrameLevel())

        local fill = background:CreateTexture(nil, "BACKGROUND")
        fill:SetTexture("Interface/BUTTONS/WHITE8X8")
        fill:SetAllPoints(background)
        background.textures = {fill}

        frame.rxpBackground = background
    end

    setTextureGroupColor(frame.rxpBackground, backgroundColor)

    if frame.rxpBorder then
        for index, key in ipairs({"top", "bottom", "left", "right"}) do
            setBorderTexture(frame.rxpBorder.textures[index], key)
        end
        setTextureGroupColor(frame.rxpBorder, borderColor)
        return
    end

    local border = CreateFrame("Frame", nil, frame)
    border:SetAllPoints(frame)
    border:SetFrameLevel(frame:GetFrameLevel() + 1)
    border.textures = {}

    local top = border:CreateTexture(nil, "BORDER")
    setBorderTexture(top, "top")
    top:SetPoint("TOPLEFT")
    top:SetPoint("TOPRIGHT")
    top:SetHeight(size)
    table.insert(border.textures, top)

    local bottom = border:CreateTexture(nil, "BORDER")
    setBorderTexture(bottom, "bottom")
    bottom:SetPoint("BOTTOMLEFT")
    bottom:SetPoint("BOTTOMRIGHT")
    bottom:SetHeight(size)
    table.insert(border.textures, bottom)

    local left = border:CreateTexture(nil, "BORDER")
    setBorderTexture(left, "left")
    left:SetPoint("TOPLEFT")
    left:SetPoint("BOTTOMLEFT")
    left:SetWidth(size)
    table.insert(border.textures, left)

    local right = border:CreateTexture(nil, "BORDER")
    setBorderTexture(right, "right")
    right:SetPoint("TOPRIGHT")
    right:SetPoint("BOTTOMRIGHT")
    right:SetWidth(size)
    table.insert(border.textures, right)

    setTextureGroupColor(border, borderColor)

    frame.rxpBorder = border
end

function addon.ui.v2:AddFrameShadow(frame, xOffset, yOffset, alpha, size)
    if frame.rxpShadow then return frame.rxpShadow end

    xOffset = xOffset or 0
    yOffset = yOffset or 0
    alpha = alpha or 0.5
    size = size or 2
    if alpha <= 0 or size <= 0 then return end

    local shadow = CreateFrame("Frame", nil, frame)
    shadow:SetPoint("TOPLEFT", frame, "TOPLEFT", xOffset - size, yOffset + size)
    shadow:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", xOffset + size, yOffset - size)
    shadow:SetFrameLevel(max(frame:GetFrameLevel() - 1, 0))
    shadow:SetAlpha(alpha)

    local function createShadowTexture()
        local texture = shadow:CreateTexture(nil, "BACKGROUND")
        texture:SetTexture("Interface/BUTTONS/WHITE8X8")
        texture:SetVertexColor(0, 0, 0, 1)
        return texture
    end

    local top = createShadowTexture()
    top:SetPoint("TOPLEFT", shadow, "TOPLEFT", size, 0)
    top:SetPoint("TOPRIGHT", shadow, "TOPRIGHT", -size, 0)
    top:SetHeight(size)
    shadow.top = top

    local bottom = createShadowTexture()
    bottom:SetPoint("BOTTOMLEFT", shadow, "BOTTOMLEFT", size, 0)
    bottom:SetPoint("BOTTOMRIGHT", shadow, "BOTTOMRIGHT", -size, 0)
    bottom:SetHeight(size)
    shadow.bottom = bottom

    local left = createShadowTexture()
    left:SetPoint("TOPLEFT", shadow, "TOPLEFT", 0, -size)
    left:SetPoint("BOTTOMLEFT", shadow, "BOTTOMLEFT", 0, size)
    left:SetWidth(size)

    local right = createShadowTexture()
    right:SetPoint("TOPRIGHT", shadow, "TOPRIGHT", 0, -size)
    right:SetPoint("BOTTOMRIGHT", shadow, "BOTTOMRIGHT", 0, size)
    right:SetWidth(size)

    local corner
    for _, point in ipairs({"TOPLEFT", "TOPRIGHT", "BOTTOMLEFT", "BOTTOMRIGHT"}) do
        corner = createShadowTexture()
        corner:SetPoint(point)
        corner:SetSize(size, size)
        shadow[point] = corner
    end

    frame.rxpShadow = shadow

    return shadow
end

function addon.ui.v2.SetFrameTopShadowShown(this, frame, shown)
    if not frame.rxpShadow then return end

    if frame.rxpShadow.top then frame.rxpShadow.top:SetShown(shown) end
    if frame.rxpShadow.TOPLEFT then frame.rxpShadow.TOPLEFT:SetShown(shown) end
    if frame.rxpShadow.TOPRIGHT then frame.rxpShadow.TOPRIGHT:SetShown(shown) end
end

function addon.ui.v2.SetFrameBottomShadowShown(this, frame, shown)
    if not frame.rxpShadow then return end

    if frame.rxpShadow.bottom then frame.rxpShadow.bottom:SetShown(shown) end
    if frame.rxpShadow.BOTTOMLEFT then frame.rxpShadow.BOTTOMLEFT:SetShown(shown) end
    if frame.rxpShadow.BOTTOMRIGHT then frame.rxpShadow.BOTTOMRIGHT:SetShown(shown) end
end

function addon.ui.v2.HideFrameTopEdge(this, frame)
    if frame.rxpBorder and frame.rxpBorder.textures[1] then frame.rxpBorder.textures[1]:Hide() end

    this:SetFrameTopShadowShown(frame, false)
end

function addon.v2:IsEnabled()
    local profile = addon.settings and addon.settings.profile

    return profile and profile.enableV2Interface
end

function addon.v2:GetGuideFontSize()
    return addon.settings.profile.guideFontSize + 2
end

function addon.ui.v2:GetTexture(textureName)
    return "Interface/AddOns/" .. addonName .. "/Textures/v2/" .. textureName
end

function addon.v2:UpdateMenuTheme(listFrame, enabled)
    if not listFrame or (enabled and not self:IsEnabled()) then return end

    local name = listFrame:GetName()
    local button, check, uncheck, checkbox, checked, text
    local backdrop = _G[name .. "Backdrop"]
    local menuBackdrop = _G[name .. "MenuBackdrop"]

    if not enabled then
        addon.ui.v2:SetFrameBackdropShown(listFrame, false)

        if listFrame.rxpV2MenuThemeApplied then
            if backdrop then backdrop:Show() end
            if menuBackdrop then menuBackdrop:Show() end
            for index = 1, listFrame.numButtons or 0 do
                button = _G[name .. "Button" .. index]
                checkbox = button and button.rxpV2Checkbox
                if checkbox then
                    checkbox:Hide()
                    if not button.notCheckable then
                        check = _G[name .. "Button" .. index .. "Check"]
                        uncheck = _G[name .. "Button" .. index .. "UnCheck"]
                        checked = button.checked
                        if type(checked) == "function" then checked = checked(button) end
                        checked = not not checked
                        if check then check:SetShown(checked) end
                        if uncheck then uncheck:SetShown(not checked) end
                    end
                end
            end
            listFrame.rxpV2MenuThemeApplied = nil
        end

        return
    end

    local theme = self:GetTheme()

    if backdrop then backdrop:Hide() end
    if menuBackdrop then menuBackdrop:Hide() end

    addon.ui.v2:ApplyFrameBackdrop(listFrame, theme.edge, theme.backgroundColors.common, theme.borderColors.commonEdge)

    addon.ui.v2:AddFrameShadow(listFrame)
    addon.ui.v2:SetFrameBackdropShown(listFrame, true)

    listFrame.rxpV2MenuThemeApplied = true

    for index = 1, listFrame.numButtons or 0 do
        button = _G[name .. "Button" .. index]
        if button then
            text = _G[name .. "Button" .. index .. "NormalText"]
            if text then text:SetFont(theme.font, addon.v2:GetGuideFontSize(), "") end

            if not button.notCheckable then
                check = _G[name .. "Button" .. index .. "Check"]
                uncheck = _G[name .. "Button" .. index .. "UnCheck"]
                if check and uncheck then
                    checkbox = button.rxpV2Checkbox
                    if not checkbox then
                        checkbox = CreateFrame("Frame", nil, button, BackdropTemplateMixin and "BackdropTemplate")
                        checkbox:SetSize(11, 11)
                        checkbox:SetPoint("CENTER", check)
                        checkbox:SetFrameLevel(button:GetFrameLevel() + 1)
                        checkbox:EnableMouse(false)

                        checkbox.checkShort = checkbox:CreateTexture(nil, "OVERLAY")
                        checkbox.checkShort:SetSize(3, 1)
                        checkbox.checkShort:SetPoint("CENTER", checkbox, "CENTER", -2, -1)
                        checkbox.checkShort:SetRotation(-math.pi / 4)

                        checkbox.checkLong = checkbox:CreateTexture(nil, "OVERLAY")
                        checkbox.checkLong:SetSize(6, 1)
                        checkbox.checkLong:SetPoint("CENTER", checkbox, "CENTER", 1, 1)
                        checkbox.checkLong:SetRotation(math.pi / 4)

                        button.rxpV2Checkbox = checkbox
                        button:HookScript("OnClick", function(this)
                            local parent = this:GetParent()
                            if parent:IsShown() and parent.rxpV2MenuThemeApplied then
                                addon.v2:UpdateMenuTheme(parent, true)
                            end
                        end)
                    end

                    checked = button.checked
                    if type(checked) == "function" then checked = checked(button) end
                    checked = not not checked
                    check:Hide()
                    uncheck:Hide()
                    checkbox:Show()
                    checkbox:SetAlpha(button:IsEnabled() and 1 or 0.5)
                    addon.ui.v2:ApplyFrameBackdrop(checkbox, theme.edge,
                                                   checked and theme.backgroundColors.activeStepCheckboxChecked or
                                                       theme.backgroundColors.activeStepCheckbox,
                                                   checked and theme.borderColors.activeStepCheckboxChecked or
                                                       theme.borderColors.commonEdge)
                    checkbox.checkShort:SetColorTexture(unpack(theme.textColor.common))
                    checkbox.checkLong:SetColorTexture(unpack(theme.textColor.common))
                    checkbox.checkShort:SetShown(checked)
                    checkbox.checkLong:SetShown(checked)
                end
            elseif button.rxpV2Checkbox then
                button.rxpV2Checkbox:Hide()
            end
        end
    end
end

function addon.v2:HookMenuListFrames(prefix)
    if not self:IsEnabled() then return end

    local listFrame
    for level = 1, 3 do
        listFrame = _G[prefix .. level]

        if listFrame and not listFrame.rxpV2MenuThemeHooked then

            listFrame:HookScript("OnShow", function(this)
                local dropdown = this.dropdown
                if dropdown and dropdown.rxpV2MenuTheme ~= nil then
                    addon.v2:UpdateMenuTheme(this, dropdown.rxpV2MenuTheme)
                elseif this.rxpV2MenuThemeApplied then
                    addon.v2:UpdateMenuTheme(this, false)
                end
            end)

            listFrame:HookScript("OnHide", function(this)
                if this.rxpV2MenuThemeApplied then addon.v2:UpdateMenuTheme(this, false) end
            end)

            listFrame.rxpV2MenuThemeHooked = true
        end
    end
end

function addon.v2:ShowGuideSelectionMenu()
    local menuList = addon.RXPFrame:GenerateMenuTable({})

    local menu, item = {}, nil

    for _, guideItem in ipairs(menuList) do
        item = guideItem

        if item.isTitle and item.text == "" then break end

        menu[#menu + 1] = item
    end

    menu[#menu + 1] = {text = "", notCheckable = 1, isTitle = 1}
    menu[#menu + 1] = {text = _G.CLOSE, notCheckable = 1, func = function(this) this:Hide() end}

    if #menu > 0 then addon:ShowMenu(menu) end
end

function addon.v2:ShowSettingsMenu()
    local menuList = addon.RXPFrame:GenerateMenuTable({})
    local menu, foundGuideDivider = {}, false

    menu[#menu + 1] = {
        text = L("Show step list"),
        checked = function() return addon.settings:IsStepListShown() end,
        func = function(this)
            addon.settings:SetStepListShown(not addon.settings:IsStepListShown())
            this:Hide()
        end
    }
    menu[#menu + 1] = {
        text = L("Hide completed steps"),
        checked = function() return addon.settings.profile.hideCompletedSteps end,
        func = function(this)
            addon.settings:SetHideCompletedSteps(not addon.settings.profile.hideCompletedSteps)
            this:Hide()
        end
    }
    menu[#menu + 1] = {
        text = L("Show unused guides"),
        checked = function() return addon.settings.profile.showUnusedGuides end,
        func = function(this)
            addon.settings.profile.showUnusedGuides = not addon.settings.profile.showUnusedGuides
            this:Hide()
        end
    }
    menu[#menu + 1] = {text = "", notCheckable = 1, isTitle = 1}

    for _, item in ipairs(menuList) do
        if foundGuideDivider then
            menu[#menu + 1] = item
        elseif item.isTitle and item.text == "" then
            foundGuideDivider = true
        end
    end

    if #menu > 0 then addon:ShowMenu(menu) end
end

function addon.v2:BuildGuideStepsSnapshot(includeRows)
    -- Translate the mutable legacy guide state into rows consumed by the V2 guide window.
    local guide = addon.currentGuide
    local profile = addon.settings and addon.settings.profile
    local rows = {}

    if not profile then return {rows = rows} end

    if not guide or guide.empty then
        return {rows = rows, empty = true}
    end

    local currentStep = addon.GetGuideProgress()
    local activeStepIndex, step, hidden, complete, text, rawtext

    local level = addon.player.level

    local skippedSteps = RXPCData and RXPCData.stepSkip or {}
    local activeSteps = addon.RXPFrame and addon.RXPFrame.activeSteps

    if activeSteps then
        for _, activeStep in ipairs(activeSteps) do
            if activeStep.index and (not activeStepIndex or activeStep.index < activeStepIndex) then
                activeStepIndex = activeStep.index
            end
        end
    end

    activeStepIndex = activeStepIndex or currentStep

    for index, guideStep in ipairs(includeRows ~= false and guide.steps or rows) do
        step = guideStep

        complete = step.completed or skippedSteps[index] or (not step.sticky and currentStep > index)
        hidden = step.hidewindow or step.hidetip or step.optional or (step.level and step.level > level) or
                     (profile.hideCompletedSteps and complete)

        text = ""

        if not hidden then
            for _, element in ipairs(step.elements or {}) do
                rawtext = nil
                if element.text and element.text ~= " " then
                    rawtext = (element.icon or addon.icons[element.tag] or "") .. L(element.text)
                elseif element.tooltipText and element.tooltipText ~= "" then
                    rawtext = L(element.tooltipText)
                elseif element.rawtext and element.rawtext ~= "" then
                    rawtext = L(element.rawtext)
                end
                if rawtext and not element.hideTooltip and rawtext ~= "" then
                    text = text .. (text == "" and "" or "\n") .. addon.ReplaceNpcIds(rawtext, element)
                end
            end
        end

        hidden = hidden or text == ""

        if not (profile.hideCompletedSteps and complete) then
            rows[#rows + 1] = {
                index = index,
                text = text,
                hidden = hidden,
                complete = complete,
                current = index == activeStepIndex
            }
        end
    end

    return {rows = rows}
end

function addon.ui.v2:RegisterRXPV2GuideStepsItem()
    local Type, Version = "RXPV2GuideStepsItem", 2
    if not AceGUI or (AceGUI:GetWidgetVersion(Type) or 0) >= Version then return end

    local function ShowMenu(this)
        local menu = addon.RXPFrame and addon.RXPFrame.bottomMenu
        local menuFrame = addon.RXPFrame and addon.RXPFrame.MenuFrame
        if not (menu and menuFrame) then return end

        menu[1].text = addon.locale.Get("Go to step") .. " " .. this.index
        menu[1].arg1 = this.index
        for _, item in ipairs(menu) do
            if item.text == addon.locale.Get("Give Feedback for step") then
                item.arg1 = this.index
                break
            end
        end

        addon:ShowMenu(menu, menuFrame, "cursor", 0, 0, "MENU")
    end

    local methods = {
        ["OnAcquire"] = function(this)
            this:UpdateSubTheme()
            this.frame:Show()
        end,

        ["OnRelease"] = function(this)
            this.row = nil
            this.index = nil
            this.frame:Hide()
        end,

        ["SetRow"] = function(this, row, force)
            local previous = this.row
            local textChanged = force or not previous or previous.index ~= row.index or previous.text ~= row.text
            local visualChanged = force or not previous or previous.complete ~= row.complete or previous.current ~=
                                      row.current

            if not textChanged and not visualChanged then return false, false end

            this.row = row
            this.index = row.index
            this.frame:SetShown(not row.hidden)

            local theme = addon.v2:GetTheme()

            if force or not previous then this:UpdateSubTheme() end

            if textChanged then
                this.text:SetText(row.text)
                this.number:SetText(row.index)
                this.numberFrame:SetWidth(max(this.number:GetStringWidth() + 6, 16))
            end

            if visualChanged then
                this.frame:SetAlpha(row.complete and 0.5 or 1)
                this.number:SetTextColor(unpack(row.current and theme.textColor.title or
                                                    theme.textColor.inactivePartyTab))
            end

            return true, textChanged
        end,

        ["UpdateHeight"] = function(this)
            this.text:SetWidth(max(this.frame:GetWidth() - this.numberFrame:GetWidth() - 8, 0))

            this.frame:SetHeight(math.max(this.text:GetStringHeight() + 9, 30))
        end,

        ["SetWidth"] = function(this, width) this.frame:SetWidth(width) end,

        ["GetHeight"] = function(this) return this.frame:GetHeight() end,

        ["UpdateTheme"] = updateTheme,

        ["UpdateSubTheme"] = function(this)
            local theme = addon.v2:GetTheme()
            local badgeBackground = theme.version == 1 and theme.backgroundColors.common or
                                    theme.backgroundColors.activeStepCheckbox
            this.text:SetFont(theme.font, addon.v2:GetGuideFontSize(), "")
            this.text:SetTextColor(unpack(theme.textColor.common))
            this.number:SetFont(theme.font, addon.v2:GetGuideFontSize() - 1, "")
            addon.ui.v2:ApplyFrameBackdrop(this.frame, theme.edge, theme.backgroundColors.common,
                                           theme.borderColors.commonEdge)
            addon.ui.v2:AddFrameShadow(this.frame)
            addon.ui.v2:ApplyFrameBackdrop(this.numberFrame, theme.edge, badgeBackground,
                                           theme.borderColors.commonEdge)
            if this.row then
                this.number:SetTextColor(unpack(this.row.current and theme.textColor.title or
                                                    theme.textColor.inactivePartyTab))
                this.frame:SetAlpha(this.row.complete and 0.5 or 1)
            end
        end
    }

    local function Constructor()
        local frame = CreateFrame("Button", nil, UIParent, BackdropTemplateMixin and "BackdropTemplate")
        frame:SetHeight(30)
        frame:RegisterForClicks("LeftButtonDown", "RightButtonDown")

        local text = frame:CreateFontString(nil, "OVERLAY")
        text:SetPoint("TOPLEFT", frame, "TOPLEFT", 4, -5)
        text:SetJustifyH("LEFT")
        text:SetJustifyV("MIDDLE")
        text:SetFont(addon.v2:GetTheme().font, addon.v2:GetGuideFontSize(), "")
        text:SetWordWrap(true)

        local numberFrame = CreateFrame("Frame", nil, frame, BackdropTemplateMixin and "BackdropTemplate")
        numberFrame:SetFrameLevel(frame:GetFrameLevel() + 2)
        numberFrame:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT")
        numberFrame:SetSize(16, 16)

        local number = numberFrame:CreateFontString(nil, "OVERLAY")
        number:SetPoint("CENTER")
        number:SetJustifyH("CENTER")
        number:SetJustifyV("MIDDLE")
        number:SetFont(addon.v2:GetTheme().font, addon.v2:GetGuideFontSize() - 1, "")

        local widget = {frame = frame, text = text, number = number, numberFrame = numberFrame, type = Type}
        for method, func in pairs(methods) do widget[method] = func end

        frame:SetScript("OnClick", function(_, button) if button == "RightButton" then ShowMenu(widget) end end)

        return AceGUI:RegisterAsWidget(widget)
    end

    AceGUI:RegisterWidgetType(Type, Constructor, Version)
end

function addon.ui.v2:RegisterRXPV2GuideSteps()
    local Type, Version = "RXPV2GuideSteps", 1
    if not AceGUI or (AceGUI:GetWidgetVersion(Type) or 0) >= Version then return end

    local function ReleaseItem(this, index)
        local item = this.items[index]

        if item then
            AceGUI:Release(item)
            this.items[index] = nil
        end
    end

    local methods = {
        ["OnAcquire"] = function(this)
            this:UpdateSubTheme()
            this.frame:Show()
        end,

        ["OnRelease"] = function(this)
            this.rows = nil

            for index in pairs(this.items) do ReleaseItem(this, index) end

            this.rowsHeight = nil
            this.rowsWidth = nil
            this.activeIndex = nil
            this.activeOffset = nil

            this.frame:Hide()
        end,

        ["SetRows"] = function(this, rows, force, scrollToActive)
            local previous, item, activeOffset, activeIndex, itemHeight, textChanged
            local height = 0

            force = force or this.rowsWidth ~= this.scroll.scrollframe:GetWidth()
            this.rows = rows
            this.rowsWidth = this.scroll.scrollframe:GetWidth()

            for index, row in ipairs(rows) do
                if row.hidden then
                    ReleaseItem(this, index)
                else
                    item = this.items[index]

                    if not item then
                        item = AceGUI:Create("RXPV2GuideStepsItem")
                        item.frame:SetParent(this.content)
                        this.items[index] = item
                    end

                    item.frame:ClearAllPoints()

                    if previous then
                        item.frame:SetPoint("TOPLEFT", previous.frame, "BOTTOMLEFT", 0, -8)
                    else
                        item.frame:SetPoint("TOPLEFT", this.content, "TOPLEFT", 0, 0)
                    end

                    item.frame:SetPoint("TOPRIGHT", this.content, "TOPRIGHT", 0, 0)

                    textChanged = select(2, item:SetRow(row, force))
                    if textChanged or force then item:UpdateHeight() end
                    addon.ui.v2:SetFrameTopShadowShown(item.frame, previous ~= nil)

                    itemHeight = item:GetHeight()
                    if row.current then
                        activeOffset = height
                        activeIndex = row.index
                    end

                    previous = item
                    height = height + itemHeight + 8
                end
            end

            for index in pairs(this.items) do if index > #rows then ReleaseItem(this, index) end end

            this.rowsHeight = height
            this.activeOffset = activeOffset
            this.content:SetHeight(math.max(height, 1))

            this:UpdateScrollbar()

            if activeOffset and (scrollToActive or activeIndex ~= this.activeIndex) then
                this.scroll:ScrollToOffset(activeOffset)
            end

            this.activeIndex = activeIndex
        end,

        ["UpdateScrollbar"] = function(this)
            local scroll = this.scroll
            local contentHeight = (this.rowsHeight or 0) + scroll:GetContentTopPadding()
            local viewHeight = scroll.scrollframe:GetHeight()

            scroll.noScrollbar = not this.frame:IsShown() or viewHeight <= 1 or contentHeight <= viewHeight
            scroll:FixScroll()
        end,

        ["ScrollToActive"] = function(this)
            if this.activeOffset then this.scroll:ScrollToOffset(this.activeOffset) end
        end,

        ["UpdateTheme"] = updateTheme,

        ["UpdateSubTheme"] = function(this)
            this.scroll:UpdateSubTheme()
            if this.rows then this:SetRows(this.rows, true) end
        end
    }

    local function Constructor()
        local frame = CreateFrame("Frame", nil, UIParent)

        local scroll = AceGUI:Create("RXPV2ScrollFrame")
        scroll.frame:SetParent(frame)
        scroll.frame:SetAllPoints(frame)

        local widget = {frame = frame, scroll = scroll, content = scroll.content, items = {}, type = Type}

        for method, func in pairs(methods) do widget[method] = func end

        scroll.scrollframe:HookScript("OnSizeChanged", function()
            if not widget.rows or widget.resizing then return end
            if widget.rowsWidth ~= scroll.scrollframe:GetWidth() then
                widget:SetRows(widget.rows)
            else
                widget:UpdateScrollbar()
            end
        end)

        return AceGUI:RegisterAsContainer(widget)
    end

    AceGUI:RegisterWidgetType(Type, Constructor, Version)
end

local function GetGuideWindowHeaderBackgroundColor(theme)
    local color = theme.version == 1 and theme.backgroundColors.common or theme.backgroundColors.guideName

    return {color[1], color[2], color[3], 0.5}
end

function addon.ui.v2.Button_OnEnter(button)
    if button:IsForbidden() then return end

    if button.GetNormalTexture then
        local texture = button:GetNormalTexture()
        if texture then
            texture:ClearAllPoints()
            texture:SetPoint("TOPLEFT", button, "TOPLEFT", -1, 1)
            texture:SetPoint("BOTTOMRIGHT", button, "BOTTOMRIGHT", 1, -1)
        end

        texture = button:GetPushedTexture()
        if texture then
            texture:ClearAllPoints()
            texture:SetPoint("TOPLEFT", button, "TOPLEFT", -1, 1)
            texture:SetPoint("BOTTOMRIGHT", button, "BOTTOMRIGHT", 1, -1)
        end

        texture = button:GetHighlightTexture()
        if texture then
            texture:ClearAllPoints()
            texture:SetPoint("TOPLEFT", button, "TOPLEFT", -1, 1)
            texture:SetPoint("BOTTOMRIGHT", button, "BOTTOMRIGHT", 1, -1)
        end
    end

    if _G.GameTooltip:IsForbidden() then return end

    _G.GameTooltip:SetOwner(button, "ANCHOR_TOP")
    _G.GameTooltip:ClearLines()
    _G.GameTooltip:AddLine(button.rxpTooltipText, 1, 1, 1)
    if button.rxpTooltipDescription then
        _G.GameTooltip:AddLine(button.rxpTooltipDescription, nil, nil, nil, true)
    end
    _G.GameTooltip:Show()
end

function addon.ui.v2.Button_OnLeave(button)
    if button:IsForbidden() then return end

    if button.GetNormalTexture then
        local texture = button:GetNormalTexture()
        if texture then texture:SetAllPoints(button) end

        texture = button:GetPushedTexture()
        if texture then texture:SetAllPoints(button) end

        texture = button:GetHighlightTexture()
        if texture then texture:SetAllPoints(button) end
    end

    if not _G.GameTooltip:IsForbidden() and _G.GameTooltip:IsOwned(button) then _G.GameTooltip:Hide() end
end

function addon.ui.v2.Hyperlink_OnEnter(frame, link)
    if frame:IsForbidden() or _G.GameTooltip:IsForbidden() then return end

    _G.GameTooltip:SetOwner(frame, "ANCHOR_CURSOR")
    _G.GameTooltip:SetHyperlink(link)
end

function addon.ui.v2:RegisterRXPV2GuideWindow()
    local Type, Version = "RXPV2GuideWindow", 10
    if not AceGUI or (AceGUI:GetWidgetVersion(Type) or 0) >= Version then return end

    local function SaveStatus(this, saveHeight)
        local frame = this.frame

        frame:StopMovingOrSizing()
        this.guideSteps.resizing = nil

        if saveHeight and not this.snapshotEmpty then
            if frame:GetHeight() < this:GetMinimumExpandedHeight() then
                if this.resizeStartedExpanded and addon.settings:IsStepListShown() then
                    addon.settings:SetStepListShown(false)
                elseif not addon.settings:IsStepListShown() then
                    frame:SetHeight(this:GetShellHeight())
                end
            elseif this.guideSteps.frame:IsShown() or not addon.settings:IsStepListShown() then
                addon.settings.profile.v2GuideWindowExpandedHeight = frame:GetHeight()

                if not addon.settings:IsStepListShown() then addon.settings:SetStepListShown(true) end
            end
        end

        this.resizeStartedExpanded = nil
        if saveHeight then this:RefreshLayout() end
        addon.settings:SaveFramePositions()
        addon.v2.events:Trigger("GuideWindowRefresh", "layout")
    end

    local methods = {
        ["GetCollapsedHeight"] = function(this) return this.upperFrame:GetHeight() end,

        ["GetShellHeight"] = function(this) return this:GetCollapsedHeight() + this.footer:GetHeight() end,

        ["GetMinimumExpandedHeight"] = function(this)
            local scrollbar = this.guideSteps.scroll.scrollbar
            return this:GetShellHeight() + 4 + scrollbar.ScrollUpButton:GetHeight() +
                       scrollbar.ScrollDownButton:GetHeight() + scrollbar.ThumbTexture:GetHeight()
        end,

        ["OnHeightSet"] = function(this, height)
            if not this.guideSteps.resizing or this.snapshotEmpty or
                not addon.settings:IsStepListShown() then return end

            local showSteps = height >= this:GetMinimumExpandedHeight() and (this.guideSteps.rowsHeight or 0) > 0
            if this.guideSteps.frame:IsShown() ~= showSteps then
                this.guideSteps.frame:SetShown(showSteps)
                this.guideSteps:UpdateScrollbar()
            end
        end,

        ["OnAcquire"] = function(this) this.frame:Show() end,

        ["OnRelease"] = function(this) this.frame:Hide() end,

        ["GetTitle"] = function(this) return this.guideName:GetText() end,

        ["SetTitle"] = function(this, guide)
            local isEmptyGuide = not guide or guide.empty
            this.guideTooltip:Hide()
            if isEmptyGuide then
                local welcome = NORMAL_FONT_COLOR:WrapTextInColorCode(L("Welcome to RestedXP"))
                this.guideGroup = nil
                this.guideName:SetText(welcome .. "\n" .. L("Select a guide:"))
            else
                this.guideGroup = guide.subgroup or guide.groupdisplayname or guide.group
                this.guideName:SetText(guide.title or addon.GetGuideName(guide) or "")
            end
        end,

        ["SetSnapshot"] = function(this, snapshot, scrollToActive)
            local profile = addon.settings.profile
            local guideStepsShown = this.guideSteps.frame:IsShown()
            local wasEmptyGuide = this.snapshotEmpty == true
            local emptyGuide = snapshot.empty
            local stepListShown = addon.settings:IsStepListShown()

            if wasEmptyGuide and not emptyGuide and stepListShown then
                profile.frameHeight = max(profile.frameHeight or 0, addon.height or 35)
            end

            if stepListShown or emptyGuide then
                this.guideSteps:SetRows(snapshot.rows, nil, scrollToActive)
            end

            local rowsHeight = this.guideSteps.rowsHeight or 0
            local showSteps = stepListShown and not emptyGuide and rowsHeight > 0

            this.snapshotEmpty = emptyGuide

            local expandedHeight = profile.v2GuideWindowExpandedHeight or 270
            if showSteps and expandedHeight < this:GetMinimumExpandedHeight() then
                profile.v2GuideWindowExpandedHeight = nil
                addon.settings:SetStepListShown(false)
                return
            end

            if showSteps then
                this.frame:SetHeight(expandedHeight)
            else
                this.frame:SetHeight(this:GetShellHeight())
            end

            this.guideStepsFrame:Show()
            this.guideSteps.frame:SetShown(showSteps)
            this.footer:Show()
            this.sizer:Show()
            addon.ui.v2:SetFrameBottomShadowShown(this.upperFrame, false)

            if guideStepsShown ~= showSteps then addon:SortTimers() end

            this.guideSteps:UpdateScrollbar()

            if showSteps and (scrollToActive or not guideStepsShown) then
                this.guideSteps:ScrollToActive()
            end
        end,

        ["RefreshLayout"] = function(this)
            if this.guideSteps.rows then this.guideSteps:SetRows(this.guideSteps.rows) end
        end,

        ["UpdateTheme"] = updateTheme,

        ["UpdateSubTheme"] = function(this)
            local theme = addon.v2:GetTheme()

            addon.ui.v2:ApplyFrameBackdrop(this.upperFrame, theme.edge, theme.version == 1 and
                                               theme.backgroundColors.common or theme.backgroundColors.guideWindow,
                                           theme.borderColors.commonEdge)
            addon.ui.v2:SetFrameBottomShadowShown(this.upperFrame, not this.guideStepsFrame:IsShown())

            addon.ui.v2:ApplyFrameBackdrop(this.guideStepsFrame, theme.edge, theme.backgroundColors.common,
                                           {0, 0, 0, 0})
            addon.ui.v2:HideFrameTopEdge(this.guideStepsFrame)

            local fontSize = addon.v2:GetGuideFontSize()
            this.guideName:SetFont(theme.font, min(fontSize, 16), "")
            this.guideName:SetTextColor(unpack(theme.textColor.common))
            this.guideTooltip.TextLeft1:SetFont(theme.font, fontSize + 2, "")
            this.guideTooltip.TextLeft2:SetFont(theme.font, fontSize, "")
            this.footerText:SetFont(theme.font, fontSize - 1, "")
            this.footerBackground:SetColorTexture(unpack(theme.version == 1 and theme.backgroundColors.common or
                                                             theme.backgroundColors.scrollbar))

            addon.ui.v2:ApplyFrameBackdrop(this.guideNameFrame, theme.edge, GetGuideWindowHeaderBackgroundColor(theme),
                                           {0, 0, 0, 0})
            local tooltipBackground = theme.backgroundColors.common
            addon.ui.v2:ApplyFrameBackdrop(this.guideTooltip, theme.edge,
                                           {tooltipBackground[1], tooltipBackground[2], tooltipBackground[3], 1},
                                           theme.borderColors.commonEdge)

            this.closebutton:SetShown(theme.version ~= 1)
            this.classIcon:SetTexture(addon.GetV1Texture(addon.player.class))

            this.iconLogo:SetTexture(theme.guideWindow.logo, nil, nil, addon.v2:GetTextureFilter())
            this.settingsButton:SetNormalTexture(theme.guideWindow.settingsIcon)
            this.settingsButton:SetPushedTexture(theme.guideWindow.settingsIcon)
            this.settingsButton:SetHighlightTexture(theme.guideWindow.settingsIcon, "ADD")
            this.guideSelectButton:SetNormalTexture(theme.guideWindow.guideSelectIcon)
            this.guideSelectButton:SetPushedTexture(theme.guideWindow.guideSelectIcon)
            this.guideSelectButton:SetHighlightTexture(theme.guideWindow.guideSelectIcon, "ADD")

            this.banner:SetTexture(theme.headerTexture.path)
            this.banner:SetTexCoord(unpack(theme.headerTexture.texCoords))

            this:SetTitle(addon.currentGuide)
            if this.snapshotEmpty or not this.guideStepsFrame:IsShown() then
                this.frame:SetHeight(this:GetShellHeight())
            end
            this:RefreshLayout()
            this.guideSteps:UpdateSubTheme()
        end
    }

    local function Constructor()
        local frame = CreateFrame("Frame", nil, UIParent, BackdropTemplateMixin and "BackdropTemplate")
        local theme = addon.v2:GetTheme()

        frame:Hide()
        frame:SetMovable(true)
        frame:SetResizable(true)
        frame:EnableMouse(true)
        frame:SetFrameStrata("BACKGROUND")
        frame:SetFrameLevel(100)

        frame:SetToplevel(true)

        local upperFrame = CreateFrame("Frame", nil, frame, BackdropTemplateMixin and "BackdropTemplate")
        upperFrame:SetPoint("TOPLEFT")
        upperFrame:SetPoint("TOPRIGHT")
        upperFrame:SetHeight(36)
        upperFrame:SetFrameLevel(frame:GetFrameLevel() + 1)
        addon.ui.v2:AddFrameShadow(upperFrame, 0, 0, 0.5, 4)

        local header = CreateFrame("Frame", nil, upperFrame)
        header:SetFrameLevel(upperFrame:GetFrameLevel() + 1)
        header:EnableMouse(true)
        header:SetPoint("TOPLEFT", 1, -1)
        header:SetPoint("TOPRIGHT", -1, -1)
        header:SetHeight(34)

        local banner = header:CreateTexture(nil, "BACKGROUND")
        banner:SetAllPoints(header)

        local guideNameFrame = CreateFrame("Frame", nil, header)
        guideNameFrame:SetAllPoints(header)
        guideNameFrame:SetFrameLevel(header:GetFrameLevel() + 1)
        guideNameFrame:EnableMouse(true)

        local logoFrame = CreateFrame("Frame", nil, header)
        logoFrame:SetAllPoints(header)
        logoFrame:SetFrameLevel(guideNameFrame:GetFrameLevel() + 2)

        local iconLogo = logoFrame:CreateTexture(nil, "ARTWORK")
        iconLogo:SetPoint("LEFT", header, "LEFT", 6, 0)
        iconLogo:SetSize(34, 34)

        local classIcon = logoFrame:CreateTexture(nil, "OVERLAY")
        classIcon:SetPoint("BOTTOMRIGHT", iconLogo, "BOTTOMRIGHT", 2, 1)
        classIcon:SetSize(19, 19)

        local settingsButton = CreateFrame("Button", nil, guideNameFrame)
        settingsButton:SetPoint("RIGHT", guideNameFrame, "RIGHT", -16, 0)
        settingsButton:SetSize(27, 27)

        iconLogo:SetTexture(theme.guideWindow.logo, nil, nil, addon.v2:GetTextureFilter())
        settingsButton:SetNormalTexture(theme.guideWindow.settingsIcon)
        settingsButton:SetPushedTexture(theme.guideWindow.settingsIcon)
        settingsButton:SetHighlightTexture(theme.guideWindow.settingsIcon, "ADD")

        settingsButton.rxpTooltipText = L("Open Settings")
        settingsButton:SetScript("OnEnter", addon.ui.v2.Button_OnEnter)
        settingsButton:SetScript("OnLeave", addon.ui.v2.Button_OnLeave)
        settingsButton:SetScript("OnClick", function() addon.v2:ShowSettingsMenu() end)

        local guideSelectButton = CreateFrame("Button", nil, guideNameFrame)
        guideSelectButton:SetPoint("RIGHT", settingsButton, "LEFT", -7, 0)
        guideSelectButton:SetSize(27, 27)
        guideSelectButton:SetFrameLevel(guideNameFrame:GetFrameLevel() + 2)
        guideSelectButton.rxpTooltipText = L("Browse Guides")
        guideSelectButton:SetScript("OnEnter", addon.ui.v2.Button_OnEnter)
        guideSelectButton:SetScript("OnLeave", addon.ui.v2.Button_OnLeave)
        guideSelectButton:SetScript("OnClick", function() addon.v2:ShowGuideSelectionMenu() end)

        local guideName = guideNameFrame:CreateFontString(nil, "OVERLAY")
        guideName:SetPoint("LEFT", guideNameFrame, "LEFT", 46, 0)
        guideName:SetPoint("RIGHT", guideSelectButton, "LEFT", -4, 0)
        guideName:SetJustifyH("LEFT")
        guideName:SetWordWrap(true)
        guideName:SetNonSpaceWrap(true)
        guideName:SetMaxLines(2)

        local closebutton = CreateFrame("Button", nil, upperFrame)
        closebutton:SetFrameStrata("LOW")
        closebutton:SetFrameLevel(120)
        closebutton:SetPoint("TOPRIGHT", upperFrame.rxpShadow, "TOPRIGHT", 8, 4)
        closebutton:SetSize(24, 24)
        closebutton:SetNormalTexture(addon.ui.v2:GetTexture("rxp-btn-close"))
        closebutton:SetPushedTexture(addon.ui.v2:GetTexture("rxp-btn-close"))
        closebutton:SetHighlightTexture(addon.ui.v2:GetTexture("rxp-btn-close"), "ADD")
        closebutton:RegisterForClicks("LeftButtonUp")

        local guideStepsFrame = CreateFrame("Frame", nil, frame, BackdropTemplateMixin and "BackdropTemplate")
        guideStepsFrame:SetPoint("TOPLEFT", upperFrame, "BOTTOMLEFT")
        guideStepsFrame:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT")
        guideStepsFrame:SetFrameLevel(frame:GetFrameLevel())
        addon.ui.v2:AddFrameShadow(guideStepsFrame, 0, 0, 0.5, 4)

        local footer = CreateFrame("Frame", nil, guideStepsFrame)
        footer:SetPoint("BOTTOMLEFT", guideStepsFrame, "BOTTOMLEFT", 0, 0)
        footer:SetPoint("BOTTOMRIGHT", guideStepsFrame, "BOTTOMRIGHT", 0, 0)
        footer:SetHeight(16)
        footer:SetFrameLevel(guideStepsFrame:GetFrameLevel() + 1)

        local footerBackground = footer:CreateTexture(nil, "BACKGROUND")
        footerBackground:SetAllPoints()

        local footerText = footer:CreateFontString(nil, "OVERLAY")
        footerText:SetPoint("CENTER")
        footerText:SetTextColor(0.65, 0.65, 0.7)

        local sizer = CreateFrame("Button", nil, guideStepsFrame)
        sizer:SetFrameLevel(footer:GetFrameLevel() + 2)
        sizer:SetPoint("BOTTOMRIGHT", guideStepsFrame, "BOTTOMRIGHT", 0, 0)
        sizer:SetSize(12, 12)
        sizer:SetNormalTexture("Interface/CHATFRAME/UI-ChatIM-SizeGrabber-Up")
        sizer:SetHighlightTexture("Interface/CHATFRAME/UI-ChatIM-SizeGrabber-Highlight", "ADD")
        sizer:EnableMouse(true)

        local guideSteps = AceGUI:Create("RXPV2GuideSteps")
        guideSteps.frame:SetParent(guideStepsFrame)
        guideSteps.frame:ClearAllPoints()
        guideSteps.frame:SetPoint("TOPLEFT", guideStepsFrame, "TOPLEFT", 2, -2)
        guideSteps.frame:SetPoint("BOTTOMRIGHT", guideStepsFrame, "BOTTOMRIGHT", -2, 16)
        guideSteps.scroll:SetContentTopPadding(4)

        local guideTooltip = CreateFrame("GameTooltip", "RXPV2GuideNameTooltip", UIParent, "SharedTooltipTemplate")
        guideTooltip.NineSlice:Hide()

        local widget = {
            frame = frame,
            upperFrame = upperFrame,
            header = header,
            banner = banner,
            closebutton = closebutton,
            iconLogo = iconLogo,
            classIcon = classIcon,
            settingsButton = settingsButton,
            guideName = guideName,
            footer = footer,
            footerBackground = footerBackground,
            footerText = footerText,
            guideNameFrame = guideNameFrame,
            guideTooltip = guideTooltip,
            guideSelectButton = guideSelectButton,
            sizer = sizer,
            guideSteps = guideSteps,
            guideStepsFrame = guideStepsFrame,
            type = Type
        }

        for method, func in pairs(methods) do widget[method] = func end

        addon.SetResizeBounds(frame, 225, widget:GetShellHeight())
        widget:UpdateTheme({})
        footerText:SetText("RestedXP Guides " .. (addon.release or ""))
        frame:SetSize(265, widget:GetShellHeight())
        guideSteps.frame:Hide()

        guideNameFrame:SetScript("OnMouseDown", function(_, button)
            if button == "LeftButton" and not addon.settings.profile.lockFrames then frame:StartMoving() end
        end)

        guideNameFrame:SetScript("OnMouseUp", function(_, button)
            SaveStatus(widget)
            if button == "RightButton" and (not addon.currentGuide or addon.currentGuide.empty) then
                addon.v2:ShowGuideSelectionMenu()
            end
        end)

        local guideNameHover = CreateFrame("Frame", nil, guideNameFrame)
        guideNameHover:SetAllPoints(guideName)
        guideNameHover:SetScript("OnEnter", function(this)
            local guide = addon.currentGuide
            if not guide or guide.empty then return end
            local name = widget:GetTitle()
            if not name or name == "" then return end

            local red, green, blue = guideName:GetTextColor()
            guideTooltip:SetOwner(this, "ANCHOR_TOP")
            guideTooltip:SetFrameStrata("TOOLTIP")
            guideTooltip:ClearLines()
            guideTooltip:AddLine(name, red, green, blue, true)
            if widget.guideGroup and widget.guideGroup ~= "" then
                red, green, blue = NORMAL_FONT_COLOR:GetRGB()
                guideTooltip:AddLine(widget.guideGroup, red, green, blue, true)
            end
            guideTooltip:Show()
        end)
        guideNameHover:SetScript("OnLeave", function() guideTooltip:Hide() end)
        guideNameHover:SetScript("OnHide", function() guideTooltip:Hide() end)
        guideNameHover:EnableMouseMotion(true)
        guideNameHover:SetMouseClickEnabled(false)

        frame:SetScript("OnMouseDown", function(_, button)
            if button == "LeftButton" and not addon.settings.profile.lockFrames then frame:StartMoving() end
        end)

        frame:SetScript("OnMouseUp", function() SaveStatus(widget) end)
        sizer:SetScript("OnMouseDown", function()
            if not addon.settings.profile.lockFrames then
                widget.resizeStartedExpanded = guideSteps.frame:IsShown()
                guideSteps.resizing = true
                frame:StartSizing("BOTTOMRIGHT")
            end
        end)

        sizer:SetScript("OnMouseUp", function() SaveStatus(widget, true) end)
        header:SetScript("OnMouseDown", function(_, button)
            if button == "LeftButton" and not addon.settings.profile.lockFrames then frame:StartMoving() end
        end)

        header:SetScript("OnMouseUp", function() SaveStatus(widget) end)

        closebutton:SetScript("OnClick", addon.settings.ToggleActive)

        return AceGUI:RegisterAsWidget(widget)
    end

    AceGUI:RegisterWidgetType(Type, Constructor, Version)
end

function addon.v2:GetGuideWindow()
    if self.state and self.state.guideWindow then return self.state.guideWindow end
    if not (self.state and addon.ui and addon.ui.v2) then return end

    local window = AceGUI:Create("RXPV2GuideWindow")
    local frame = window.frame

    self.state.guideWindow = window
    _G.RXPV2GuideWindow = window
    addon.enabledFrames.RXPV2GuideWindow = frame

    frame.IsFeatureEnabled = function()
        return addon.v2:IsEnabled() and not addon.settings.profile.hideGuideWindow, false
    end

    addon.RXPFrame:HookScript("OnShow", function()
        if addon.v2:IsEnabled() and not addon.settings.profile.hideGuideWindow then frame:Show() end
    end)

    addon.RXPFrame:HookScript("OnHide", function() if addon.v2:IsEnabled() then frame:Hide() end end)

    local profile = addon.settings.profile
    local positions = profile.framePositions

    if positions and positions.RXPV2GuideWindow then
        addon.settings:LoadFramePosition("RXPV2GuideWindow", frame)
    else
        frame:ClearAllPoints()
        frame:SetPoint("LEFT", UIParent, "LEFT", 0, 35)
    end

    frame:SetScale(profile.windowScale)

    if not profile.v2GuideWindowExpandedHeight and frame:GetHeight() >= window:GetMinimumExpandedHeight() then
        profile.v2GuideWindowExpandedHeight = frame:GetHeight()
    end

    frame:SetHeight(window:GetShellHeight())

    return window
end

function addon.v2:GetGuideWindowAnchorFrame()
    if not self:IsEnabled() then return end

    local window = self.state and self.state.guideWindow

    return window and window.frame
end

function addon.v2:UpdateGuideWindow(scrollToActive)
    if not self:IsEnabled() then return end

    local window = self:GetGuideWindow()
    if not window then return end

    window:SetSnapshot(self:BuildGuideStepsSnapshot(addon.settings:IsStepListShown()), scrollToActive)

    window.frame:SetShown(not addon.settings.profile.hideGuideWindow and addon.settings.profile.showEnabled ~= false)
end

function addon.v2:DisableLegacyGuideWindow()
    local legacy = addon.RXPFrame
    local frames = {
        legacy.BottomFrame, legacy.GuideName, legacy.Footer, legacy.CurrentStepFrame, legacy.ScrollFrame,
        legacy.ScrollChild
    }

    local scrollbar = legacy.ScrollFrame and legacy.ScrollFrame.ScrollBar

    legacy:SetScript("OnUpdate", nil)
    legacy:SetScript("OnMouseDown", nil)
    legacy:SetScript("OnMouseUp", nil)
    legacy:EnableMouse(false)

    for _, frame in ipairs(frames) do
        frame:Hide()
        frame:SetScript("OnUpdate", nil)
        frame:SetScript("OnMouseDown", nil)
        frame:SetScript("OnMouseUp", nil)
        frame:EnableMouse(false)
    end

    if scrollbar then
        if not scrollbar.rxpV2HideHook then
            scrollbar:HookScript("OnShow", function(this)
                if addon.v2:IsEnabled() then this:Hide() end
            end)

            scrollbar.rxpV2HideHook = true
        end

        scrollbar:Hide()
        scrollbar:EnableMouse(false)

        if scrollbar.ScrollUpButton then scrollbar.ScrollUpButton:Hide() end
        if scrollbar.ScrollDownButton then scrollbar.ScrollDownButton:Hide() end
    end
end

function addon.ui.v2:RegisterRXPV2ScrollFrame()
    --[[-----------------------------------------------------------------------------
    ScrollFrame Container
    Plain container that scrolls its content and doesn't grow in height.
    -------------------------------------------------------------------------------]]
    local Type, Version = "RXPV2ScrollFrame", 20
    if not AceGUI or (AceGUI:GetWidgetVersion(Type) or 0) >= Version then return end

    --[[-----------------------------------------------------------------------------
    Support functions
    -------------------------------------------------------------------------------]]
    local function FixScrollOnUpdate(frame)
        frame:SetScript("OnUpdate", nil)
        frame.obj:FixScroll()
    end

    --[[-----------------------------------------------------------------------------
    Scripts
    -------------------------------------------------------------------------------]]
    --[[-----------------------------------------------------------------------------
    Methods
    -------------------------------------------------------------------------------]]
    local methods = {
        ["Hide"] = function(this) this.frame:Hide() end,
        ["Show"] = function(this) this.frame:Show() end,
        ["SetShown"] = function(this, shown) this.frame:SetShown(shown) end,
        ["GetHeight"] = function(this) return this.frame:GetHeight() end,

        ["OnAcquire"] = function(this)
            this.contentTopPadding = 0
            this:SetScroll(0)
            this.scrollframe:SetScript("OnUpdate", FixScrollOnUpdate)
            this:UpdateSubTheme()
        end,

        ["OnRelease"] = function(this)
            this.status = nil
            this.noScrollbar = nil

            for k in pairs(this.localstatus) do this.localstatus[k] = nil end

            this.scrollframe:SetPoint("BOTTOMRIGHT")
            this.scrollbar:Hide()
            this.contentTopPadding = 0

            this.content.height, this.content.width, this.content.original_width = nil, nil, nil
        end,

        ["SetScroll"] = function(this, value)
            local status = this.status or this.localstatus
            local viewheight = this.scrollframe:GetHeight()
            local height = this.content:GetHeight()
            local offset

            if viewheight > height then
                offset = 0
            else
                offset = floor((height - viewheight) / 1000.0 * value)
            end

            this.content:ClearAllPoints()
            this.content:SetPoint("TOPLEFT", 2, offset - this.contentTopPadding)
            this.content:SetPoint("TOPRIGHT", -2, offset - this.contentTopPadding)

            status.offset = offset
            status.scrollvalue = value
        end,

        ["ScrollToOffset"] = function(this, offset)
            local value
            local scrollable = this.content:GetHeight() - this.scrollframe:GetHeight()

            if scrollable > 0 then
                value = min(max(offset, 0), scrollable) / scrollable * 1000
            else
                value = 0
            end

            this.scrollbar:SetValue(value)
            this:SetScroll(value)
        end,

        ["MoveScroll"] = function(this, value)
            local status = this.status or this.localstatus
            local height, viewheight = this.scrollframe:GetHeight(), this.content:GetHeight()

            if this.scrollbar:IsShown() then
                local diff = height - viewheight
                local delta = 1

                if value < 0 then delta = -1 end

                this.scrollbar:SetValue(min(max(status.scrollvalue + delta * (1000 / (diff / 45)), 0), 1000))
            end
        end,

        ["FixScroll"] = function(this)
            if this.updateLock then return end
            this.updateLock = true

            local status = this.status or this.localstatus
            local height, viewheight = this.scrollframe:GetHeight(), this.content:GetHeight()

            if this.noScrollbar or height <= 1 or viewheight <= 1 then
                local scrollbarWasShown = this.scrollbar:IsShown()

                this:SetScroll(0)
                if this.scrollbar:GetValue() ~= 0 then this.scrollbar:SetValue(0) end
                this.scrollbar:Hide()
                this.scrollframe:SetPoint("BOTTOMRIGHT")

                if scrollbarWasShown and this.content.original_width then
                    this.content.width = max(this.content.original_width - 4, 0)
                    this:DoLayout()
                end

                this.updateLock = nil

                return
            end

            local offset = status.offset or 0

            if viewheight < height + 2 then
                if this.scrollbar:IsShown() then
                    this.scrollbar:Hide()
                    this.scrollbar:SetValue(0)
                    this.scrollframe:SetPoint("BOTTOMRIGHT")

                    if this.content.original_width then
                        this.content.width = max(this.content.original_width - 4, 0)
                    end

                    this:DoLayout()
                end
            else
                if not this.scrollbar:IsShown() then
                    this.scrollbar:Show()
                    this.scrollframe:SetPoint("BOTTOMRIGHT", -20, 0)

                    if this.content.original_width then
                        this.content.width = max(this.content.original_width - 24, 0)
                    end

                    this:DoLayout()
                end

                local value = (offset / (viewheight - height) * 1000)

                if value > 1000 then value = 1000 end

                this.scrollbar:SetValue(value)
                this:SetScroll(value)

                if value < 1000 then
                    this.content:ClearAllPoints()
                    this.content:SetPoint("TOPLEFT", 2, offset - this.contentTopPadding)
                    this.content:SetPoint("TOPRIGHT", -2, offset - this.contentTopPadding)
                    status.offset = offset
                end
            end

            this.updateLock = nil
        end,

        ["LayoutFinished"] = function(this, width, height)
            this.content:SetHeight((height or 0) + this.contentTopPadding)

            -- update the scrollframe
            this:FixScroll()

            -- schedule another update when everything has "settled"
            this.scrollframe:SetScript("OnUpdate", FixScrollOnUpdate)
        end,

        ["UpdateSubTheme"] = function(this)
            updateScrollBarVisuals(this.scrollbar, this.scrollbg, addon.v2:GetTheme())
        end,

        ["UpdateTheme"] = updateTheme,

        ["GetContentTopPadding"] = function(this) return this.contentTopPadding end,

        ["GetContentHeight"] = function(this) return this.content:GetHeight() end,

        ["SetContentTopPadding"] = function(this, padding)
            this.contentTopPadding = padding or 0

            this:SetScroll((this.status or this.localstatus).scrollvalue or 0)
        end,

        ["SetStatusTable"] = function(this, status)
            assert(type(status) == "table")

            this.status = status
            if not status.scrollvalue then status.scrollvalue = 0 end
        end,

        ["OnWidthSet"] = function(this, width)
            local content = this.content

            content.width = max(width - 4 - (this.scrollbar:IsShown() and 20 or 0), 0)
            content.original_width = width
        end,

        ["OnHeightSet"] = function(this, height)
            local content = this.content

            content.height = height
        end
    }
    --[[-----------------------------------------------------------------------------
    Constructor
    -------------------------------------------------------------------------------]]
    local function Constructor()
        local frame = CreateFrame("Frame", nil, UIParent)
        local num = AceGUI:GetNextWidgetNum(Type)

        local scrollframe = CreateFrame("ScrollFrame", nil, frame)
        scrollframe:SetPoint("TOPLEFT")
        scrollframe:SetPoint("BOTTOMRIGHT")
        scrollframe:EnableMouseWheel(true)
        scrollframe:SetScript("OnMouseWheel", function(this, value) this.obj:MoveScroll(value) end)
        scrollframe:SetScript("OnSizeChanged", function(this)
            this:SetScript("OnUpdate", FixScrollOnUpdate)
        end)

        local scrollbar = CreateFrame("Slider", ("RXPV2ScrollFrame%dScrollBar"):format(num), scrollframe,
                                      "RXPV2ScrollBarTemplate")

        local buttonHeight = scrollbar.ScrollUpButton:GetHeight()
        scrollbar:SetPoint("TOPLEFT", scrollframe, "TOPRIGHT", 2, -buttonHeight - 1)
        scrollbar:SetPoint("BOTTOMLEFT", scrollframe, "BOTTOMRIGHT", 2, buttonHeight + 1)
        scrollbar:SetMinMaxValues(0, 1000)
        scrollbar:SetValueStep(1)
        scrollbar:SetValue(0)
        scrollbar:SetWidth(16)
        scrollbar:Hide()

        -- set the script as the last step, so it doesn't fire yet
        scrollbar:SetScript("OnValueChanged", function(this, value) this.obj:SetScroll(value) end)

        local scrollbg = scrollbar:CreateTexture(nil, "BACKGROUND")
        scrollbg:SetAllPoints(scrollbar)

        -- Container Support
        local content = CreateFrame("Frame", nil, scrollframe)
        content:SetPoint("TOPLEFT", 2, 0)
        content:SetPoint("TOPRIGHT", -2, 0)
        content:SetHeight(400)
        scrollframe:SetScrollChild(content)

        local widget = {
            contentTopPadding = 0,
            localstatus = {scrollvalue = 0},
            scrollframe = scrollframe,
            scrollbar = scrollbar,
            scrollbg = scrollbg,
            content = content,
            frame = frame,
            type = Type
        }

        for method, func in pairs(methods) do widget[method] = func end

        scrollframe.obj, scrollbar.obj = widget, widget

        return AceGUI:RegisterAsContainer(widget)
    end

    AceGUI:RegisterWidgetType(Type, Constructor, Version)

end

function addon.ui.v2:RegisterRXPV2ActiveStepsFrame()
    --[[-----------------------------------------------------------------------------
    Frame Container
    -------------------------------------------------------------------------------]]
    local Type, Version = "RXPV2ActiveStepsFrame", 4
    if not AceGUI or (AceGUI:GetWidgetVersion(Type) or 0) >= Version then return end

    --[[-----------------------------------------------------------------------------
    Methods
    -------------------------------------------------------------------------------]]
    local methods = {
        ["OnAcquire"] = function(this)
            this:Show()
            this.IsFeatureEnabled = function() return true, false end

            -- Do not SaveFramePositions / LoadFramePositions
            this.savePosition = false
        end,

        ["Hide"] = function(this) this.frame:Hide() end,

        ["Show"] = function(this) this.frame:Show() end,

        ["SetShown"] = function(this, shown) this.frame:SetShown(shown) end,

        ["IsForbidden"] = function(this) return this.frame:IsForbidden() end,

        ["LayoutFinished"] = function(this, width, height)
            if this.noAutoHeight then return end

            this:SetHeight((height or 0) + 8)
        end,

        ["OnHeightSet"] = function(this, height)
            local content = this.content

            content:SetHeight(height)
            content.height = height
        end,

        ["UpdateTheme"] = updateTheme
    }

    --[[-----------------------------------------------------------------------------
    Constructor
    -------------------------------------------------------------------------------]]

    local function Constructor()
        local frame = CreateFrame("Frame", nil, addon.RXPFrame or UIParent)
        frame:Hide()

        frame:EnableMouse(true)
        frame:SetMovable(false)
        frame:SetResizable(false)
        frame:SetToplevel(true)

        -- Keep Active Steps above every guide-header decoration, even after the
        -- movable guide window receives focus and raises within BACKGROUND.
        frame:SetFrameStrata("LOW")
        frame:SetFrameLevel(100)

        frame:SetScript("OnShow", function(this) this.obj:Fire("OnShow") end)
        frame:SetScript("OnHide", function(this) this.obj:Fire("OnClose") end)

        -- Container Support
        local content = CreateFrame("Frame", nil, frame)
        content:SetPoint("TOPLEFT", 0, -8)
        content:SetPoint("BOTTOMRIGHT", 0, 8)

        local widget = {content = content, frame = frame, type = Type}

        for method, func in pairs(methods) do widget[method] = func end

        return AceGUI:RegisterAsContainer(widget)
    end

    AceGUI:RegisterWidgetType(Type, Constructor, Version)

end

function addon.ui.v2:RegisterRXPV2ActivePartyStepsFrame()
    --[[-----------------------------------------------------------------------------
    Frame Container
    -------------------------------------------------------------------------------]]
    local Type, Version = "RXPV2ActivePartyStepsFrame", 11
    if not AceGUI or (AceGUI:GetWidgetVersion(Type) or 0) >= Version then return end

    local tabHeight, activeTabHeight = 22, 24

    local function SaveFrameStatus(frame)
        frame:StopMovingOrSizing()

        local this = frame.obj
        local status = this.status or this.localstatus

        status.width = frame:GetWidth()
        status.height = frame:GetHeight()
        status.top = frame:GetTop()
        status.left = frame:GetLeft()

        addon.settings:SaveFramePositions()
    end

    --[[-----------------------------------------------------------------------------
    Methods
    -------------------------------------------------------------------------------]]
    local methods = {
        ["OnAcquire"] = function(this)
            this.frame:SetParent(UIParent)
            this.frame:SetFrameStrata("MEDIUM")
            this.frame:SetFrameLevel(100)

            this.activeTab = nil
            this.playerContainers = this.playerContainers or {}
            this.tabButtons = this.tabButtons or {}
            this.unusedTabButtons = this.unusedTabButtons or {}
            this.autoSize = addon.settings.profile.activePartyStepsV2AutoSize ~= false

            this:UpdateSubTheme({})
            this:ApplyStatus()
            this:Show()

            this.IsFeatureEnabled = function() return true, false end
        end,

        ["OnRelease"] = function(this)
            this.status = nil

            wipe(this.localstatus)

            this.activeTab = nil
            this.autoSize = nil

            wipe(this.playerContainers)

            for player, tab in pairs(this.tabButtons or {}) do
                tab:Hide()

                tab.rxpPlayer = nil

                if tab.rxpHighlight then tab.rxpHighlight:Hide() end

                this.tabButtons[player] = nil
                this.unusedTabButtons[#this.unusedTabButtons + 1] = tab
            end
        end,

        ["OnWidthSet"] = function(this, width)
            local content = this.content
            local contentwidth = width - 6 - 6

            if contentwidth < 0 then contentwidth = 0 end

            content:SetWidth(contentwidth)
            content.width = contentwidth

            for _, child in pairs(this.playerContainers or {}) do child:SetWidth(contentwidth) end
        end,

        ["GetWidth"] = function(this) return this.frame:GetWidth() end,

        ["GetHeight"] = function(this) return this.frame:GetHeight() end,

        ["SetSize"] = function(this, width, height)
            this:SetWidth(width)
            this:SetHeight(height)
        end,

        ["SetScale"] = function(this, scale) this.frame:SetScale(scale) end,

        ["OnHeightSet"] = function(this, height)
            local content = this.content
            local contentheight = height - 5 - 14

            if contentheight < 0 then contentheight = 0 end

            content:SetHeight(contentheight)
            content.height = contentheight

            for _, child in pairs(this.playerContainers or {}) do child:SetHeight(contentheight) end
        end,

        ["SetPlayerContainer"] = function(this, player, childContainer)
            this.playerContainers[player] = childContainer

            childContainer.frame:ClearAllPoints()
            childContainer.frame:SetPoint("TOPLEFT", this.content, "TOPLEFT", 0, 0)
            childContainer.frame:SetPoint("BOTTOMRIGHT", this.content, "BOTTOMRIGHT", 0, 0)
            -- Keep the protruding 9px Step badge inside the scroll frame's clip region.
            childContainer:SetContentTopPadding(10)
            childContainer:SetWidth(this.content.width or this.content:GetWidth())
            childContainer:SetHeight(this.content.height or this.content:GetHeight())
            childContainer.frame:SetShown(this.activeTab == player)
        end,

        ["RemovePlayerContainer"] = function(this, player) this.playerContainers[player] = nil end,

        ["RefreshTabTheme"] = function(this, tab, active)
            local theme = addon.v2:GetTheme()

            tab.text:SetFont(theme.font, 12, "")
            local labelWidth = ceil(tab.text:GetStringWidth())
            tab.text:SetWidth(labelWidth)
            tab:SetWidth(labelWidth + 16)
            tab.text:SetTextColor(unpack(active and theme.textColor.title or theme.textColor.inactivePartyTab))

            addon.ui.v2:ApplyFrameBackdrop(tab, theme.edge, theme.backgroundColors.common,
                                           theme.borderColors.commonEdge)
            tab.rxpBorder.textures[1]:Show()
            tab.rxpBorder.textures[2]:Hide()

            if not tab.rxpHighlight then
                tab.rxpHighlight = tab.rxpBackground:CreateTexture(nil, "OVERLAY")
                tab.rxpHighlight:SetAllPoints()
                tab.rxpHighlight:SetColorTexture(1, 1, 1, 0.12)
                tab.rxpHighlight:Hide()
            end
        end,

        ["SetActiveTab"] = function(this, player)
            this.activeTab = player

            for tabPlayer, tab in pairs(this.tabButtons or {}) do
                tab:SetHeight(tabPlayer == player and activeTabHeight or tabHeight)
                this:RefreshTabTheme(tab, tabPlayer == player)
            end

            for containerPlayer, childContainer in pairs(this.playerContainers or {}) do
                childContainer.frame:SetShown(containerPlayer == player)
            end

            this:RefreshActiveContent()
        end,

        ["RefreshActiveContent"] = function(this)
            local activeContainer = this.activeTab and this.playerContainers[this.activeTab]
            if not activeContainer then return end

            activeContainer:DoLayout()
            this:FitToActiveContent()
        end,

        ["FitToActiveContent"] = function(this)
            if not this.autoSize then return end

            local activeContainer = this.activeTab and this.playerContainers[this.activeTab]
            if not activeContainer or not activeContainer.content then return end

            local contentHeight = activeContainer.content:GetHeight() or 0
            local targetHeight = contentHeight + 5 + 14

            this:SetHeight(max(targetHeight, 105))
        end,

        ["SetTabs"] = function(this, players, activePlayer)
            local previousTab
            local tab, player
            local usedTabs = {}

            for playerIndex = 1, #players do
                player = players[playerIndex]
                tab = this.tabButtons[player]

                if not tab then tab = table.remove(this.unusedTabButtons) end

                if not tab then
                    tab = CreateFrame("Button", nil, this.frame, BackdropTemplateMixin and "BackdropTemplate")

                    tab:SetFrameLevel(this.frame:GetFrameLevel() + 2)
                    tab:EnableMouse(true)
                    tab:RegisterForClicks("LeftButtonUp", "RightButtonUp")
                    tab:SetScript("OnClick", function(this, button)
                        local widget = this:GetParent().obj

                        if button == "RightButton" then
                            widget:Fire("OnMenuRequested")
                            return
                        end

                        widget:SetActiveTab(this.rxpPlayer)
                        widget:Fire("OnTabSelected", this.rxpPlayer)
                    end)
                    tab:SetScript("OnMouseDown", function(this, button)
                        if button == "RightButton" then return end

                        this:GetParent():StartMoving()
                        AceGUI:ClearFocus()
                    end)
                    tab:SetScript("OnMouseUp", function(this) SaveFrameStatus(this:GetParent()) end)
                    tab:SetScript("OnEnter", function(this)
                        if this.rxpHighlight then this.rxpHighlight:Show() end
                    end)
                    tab:SetScript("OnLeave", function(this)
                        if this.rxpHighlight then this.rxpHighlight:Hide() end
                    end)

                    tab.text = tab:CreateFontString(nil, "OVERLAY")
                    tab.text:SetFont(addon.v2:GetTheme().font, 12, "")
                    tab.text:SetPoint("CENTER", tab, 0, -1)
                    tab.text:SetJustifyH("CENTER")
                    tab.text:SetJustifyV("MIDDLE")

                    if tab.text.SetWordWrap then tab.text:SetWordWrap(false) end
                    if tab.text.SetNonSpaceWrap then tab.text:SetNonSpaceWrap(false) end
                end

                this.tabButtons[player] = tab

                tab.rxpPlayer = player

                tab.text:SetText(player)

                tab:ClearAllPoints()

                if previousTab then
                    tab:SetPoint("TOPLEFT", previousTab, "TOPRIGHT", 3, 0)
                else
                    tab:SetPoint("TOPLEFT", this.frame, "TOPLEFT", 18, tabHeight)
                end

                tab:Show()

                previousTab = tab
                usedTabs[player] = true
            end

            for tabPlayer, tab in pairs(this.tabButtons or {}) do
                if not usedTabs[tabPlayer] then
                    tab:Hide()

                    tab.rxpPlayer = nil
                    if tab.rxpHighlight then tab.rxpHighlight:Hide() end

                    this.tabButtons[tabPlayer] = nil
                    this.unusedTabButtons[#this.unusedTabButtons + 1] = tab
                end
            end

            this:SetActiveTab(activePlayer)
        end,

        ["UpdateTheme"] = updateTheme,

        ["UpdateSubTheme"] = function(this, payload)
            local theme = addon.v2:GetTheme()
            addon.ui.v2:ApplyFrameBackdrop(this.frame, theme.edge, theme.backgroundColors.common,
                                           theme.borderColors.commonEdge)
            this.footerBackground:SetColorTexture(unpack(theme.version == 1 and theme.backgroundColors.common or
                                                             theme.backgroundColors.scrollbar))
            this.footertext:SetFont(theme.font, addon.v2:GetGuideFontSize() - 1, "")
            for player, tab in pairs(this.tabButtons or {}) do
                this:RefreshTabTheme(tab, player == this.activeTab)
            end
            if payload and payload.updateChildren then
                for _, container in pairs(this.playerContainers or {}) do
                    if container.UpdateTheme then container:UpdateTheme({updateChildren = true}) end
                end
            end
            updatePartyFrameBackgroundVisibility(this, payload)
        end,

        ["Hide"] = function(this) this.frame:Hide() end,

        ["Show"] = function(this) this.frame:Show() end,

        ["SetShown"] = function(this, shown) this.frame:SetShown(shown) end,

        ["IsForbidden"] = function(this) return this.frame:IsForbidden() end,

        -- called to set an external table to store status in
        ["SetStatusTable"] = function(this, status)
            assert(type(status) == "table")

            this.status = status
            this.autoSize = addon.settings.profile.activePartyStepsV2AutoSize ~= false

            this:ApplyStatus()
        end,

        ["ApplyStatus"] = function(this)
            local status = this.status or this.localstatus
            local frame = this.frame

            this:SetWidth(max(status.width or 265, 265))
            this:SetHeight(max(status.height or 105, 105))

            frame:ClearAllPoints()

            if status.top and status.left then
                frame:SetPoint("TOP", UIParent, "BOTTOM", 0, status.top)
                frame:SetPoint("LEFT", UIParent, "LEFT", status.left, 0)
            else
                frame:SetPoint("CENTER")
            end
        end
    }

    --[[-----------------------------------------------------------------------------
    Constructor
    -------------------------------------------------------------------------------]]

    local function Constructor()
        local frame = CreateFrame("Frame", nil, UIParent, BackdropTemplateMixin and "BackdropTemplate")
        frame:Hide()

        frame:EnableMouse(true)
        frame:SetMovable(true)
        frame:SetResizable(true)
        frame:SetFrameStrata("BACKGROUND")
        frame:SetFrameLevel(100)

        local theme = addon.v2:GetTheme()

        self:ApplyFrameBackdrop(frame, theme.edge, theme.backgroundColors.common, theme.borderColors.commonEdge)
        self:AddFrameShadow(frame, 0, 0, 0.5, 4)

        if frame.SetResizeBounds then -- WoW 10.0
            frame:SetResizeBounds(265, 105)
        else
            frame:SetMinResize(265, 105)
        end

        frame:SetToplevel(true)
        frame:SetScript("OnShow", function(this) this.obj:Fire("OnShow") end)
        frame:SetScript("OnHide", function(this) this.obj:Fire("OnClose") end)
        frame:SetScript("OnMouseDown", function(this)
            this:StartMoving()
            AceGUI:ClearFocus()
        end)
        frame:SetScript("OnMouseUp", function(this)
            SaveFrameStatus(this)
            AceGUI:ClearFocus()
        end)

        local closebutton = CreateFrame("Button", nil, frame)
        closebutton:SetFrameLevel(frame:GetFrameLevel() + 20)
        closebutton:SetSize(24, 24)
        closebutton:SetPoint("TOPRIGHT", frame.rxpShadow, "TOPRIGHT", 10, 10)
        closebutton:SetNormalTexture(addon.ui.v2:GetTexture("rxp-btn-close"))
        closebutton:SetPushedTexture(addon.ui.v2:GetTexture("rxp-btn-close"))
        closebutton:SetHighlightTexture(addon.ui.v2:GetTexture("rxp-btn-close"), "ADD")
        closebutton:RegisterForClicks("LeftButtonUp", "RightButtonUp")
        closebutton:SetScript("OnClick", function(this, mouseButton)
            local widget = this:GetParent().obj

            if mouseButton == "RightButton" then
                widget:Fire("OnMenuRequested")
                return
            end

            widget:Fire("OnCloseClicked")
            widget:Hide()
        end)

        local footer = CreateFrame("Frame", nil, frame)
        footer:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", 1, 1)
        footer:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -1, 1)
        footer:SetHeight(12)
        footer:SetFrameLevel(frame:GetFrameLevel() + 1)

        local footerBackground = footer:CreateTexture(nil, "BACKGROUND")
        footerBackground:SetAllPoints()
        footerBackground:SetColorTexture(unpack(theme.version == 1 and theme.backgroundColors.common or
                                                    theme.backgroundColors.scrollbar))

        local footertext = footer:CreateFontString(nil, "OVERLAY")
        footertext:SetPoint("CENTER", footer, 0, 0)
        footertext:SetTextColor(0.65, 0.65, 0.7)
        footertext:SetFont(theme.font, addon.v2:GetGuideFontSize() - 1, "")
        footertext:SetText("RestedXP: Active Party Steps")

        local sizer = CreateFrame("Button", nil, frame)

        sizer:SetFrameLevel(footer:GetFrameLevel() + 2)
        sizer:SetSize(10, 10)
        sizer:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -2, 2)
        sizer:SetNormalTexture("Interface/CHATFRAME/UI-ChatIM-SizeGrabber-Up")
        sizer:SetHighlightTexture("Interface/CHATFRAME/UI-ChatIM-SizeGrabber-Highlight", "ADD")
        sizer:EnableMouse(true)
        sizer:SetScript("OnMouseDown", function(this)
            local widget = this:GetParent().obj

            if widget.autoSize then
                widget.autoSize = false
                addon.settings.profile.activePartyStepsV2AutoSize = false
            end

            widget.frame:StartSizing("BOTTOMRIGHT")
            AceGUI:ClearFocus()
        end)
        sizer:SetScript("OnMouseUp", function(this) SaveFrameStatus(this:GetParent()) end)

        -- Container Support
        local content = CreateFrame("Frame", nil, frame, BackdropTemplateMixin and "BackdropTemplate")
        content:SetPoint("TOPLEFT", 6, -5)
        content:SetPoint("BOTTOMRIGHT", -6, 14)

        local widget = {
            localstatus = {},
            closebutton = closebutton,
            footer = footer,
            footerBackground = footerBackground,
            footertext = footertext,
            sizer = sizer,
            content = content,
            frame = frame,
            type = Type
        }

        for method, func in pairs(methods) do widget[method] = func end

        return AceGUI:RegisterAsContainer(widget)
    end

    AceGUI:RegisterWidgetType(Type, Constructor, Version)

end

function addon.ui.v2:RegisterRXPV2ActiveStepItem()
    local Type, Version = "RXPV2ActiveStepItem", 7
    if not AceGUI or (AceGUI:GetWidgetVersion(Type) or 0) >= Version then return end

    local transparent = {0, 0, 0, 0}
    local updateElementCheckbox

    local function releaseElementRow(row)
        addon.ReleaseActiveStepElement(row)
        addon.ActiveStepElementOnLeave(row)

        row.text:SetText("")
        row.rxpQuestLink = nil
        row.linkHighlight:Hide()
        row.hoverFrame:Hide()
        row.element = nil
        row.button:SetChecked(false)
        row.button.rxpHovered = nil

        updateElementCheckbox(row.button)

        if _G.GameTooltip:GetOwner() == row.button.rxpHoverFrame then _G.GameTooltip:Hide() end

        row:Hide()
    end

    local function layoutElements(this)
        local rows = this.elementRows
        local rowCount = this.activeElementRows or 0

        if not rows or rowCount == 0 then return end

        local width = this.content:GetWidth()

        if not width or width <= 0 then return end
        if not this.rxpElementsDirty and this.rxpLayoutWidth == width then return end

        local row, element, hasButton, hasIcon, textLeft, textTop, textWidth, textHeight, textAvailable, rowHeight
        local height = 0

        for rowIndex = 1, rowCount do
            row = rows[rowIndex]
            element = row.element
            hasButton = not element.textOnly
            hasIcon = row.icon:IsShown()

            if hasIcon then
                textLeft = 33
                textTop = -3
            else
                textLeft = hasButton and 20 or 17
                textTop = -1
            end

            row:SetWidth(width)
            textAvailable = max(0, width - textLeft)

            row.text:ClearAllPoints()
            row.text:SetPoint("TOPLEFT", row, "TOPLEFT", textLeft, textTop)
            row.text:SetPoint("TOPRIGHT", row, "TOPRIGHT", 0, textTop)
            row.text:SetWidth(textAvailable)

            textWidth = min(row.text:GetStringWidth(), textAvailable)
            textHeight = row.text:GetStringHeight()

            rowHeight = 0
            if hasButton or hasIcon or textHeight > 0 then
                rowHeight = max(16, abs(textTop) + math.ceil(textHeight * 1.05) + 1)
            end

            row:SetHeight(max(1, rowHeight))

            row.hoverFrame:ClearAllPoints()
            row.hoverFrame:SetPoint("TOPLEFT", row, "TOPLEFT", textLeft, textTop)
            row.hoverFrame:SetSize(textWidth, textHeight)
            row.hoverFrame:SetShown((row.rxpQuestLink or element.tag == "link") and textWidth > 0 and textHeight > 0)

            row.layoutHeight = rowHeight
            row:ClearAllPoints()
            row:SetPoint("TOPLEFT", this.content, "TOPLEFT", 0, -height)
            row:SetPoint("TOPRIGHT", this.content, "TOPRIGHT", 0, -height)

            height = height + rowHeight
        end

        this:SetHeight(height + 22)
        this.rxpElementsDirty = nil
        this.rxpLayoutWidth = width
    end

    updateElementCheckbox = function(button, force)
        local theme = addon.v2:GetTheme()
        local checked = not not button:GetChecked()
        local hovered = not not button.rxpHovered

        if not force and button.rxpChecked == checked and button.rxpHoverState == hovered and button.rxpCheckboxTheme ==
            theme then return end

        button.rxpChecked = checked
        button.rxpHoverState = hovered
        button.rxpCheckboxTheme = theme

        local background = not hovered and checked and theme.backgroundColors.activeStepCheckboxChecked or
                               theme.backgroundColors.activeStepCheckbox

        local border = not hovered and checked and theme.borderColors.activeStepCheckboxChecked or
                           theme.borderColors.commonEdge

        addon.ui.v2:ApplyFrameBackdrop(button, theme.edge, background, border)

        button.rxpBackground:SetShown(not hovered)
        button.rxpBorder:SetShown(not hovered)
        button.rxpCheckShort:SetShown(checked and not hovered)
        button.rxpCheckLong:SetShown(checked and not hovered)

        addon.ui.v2:ApplyFrameBackdrop(button.rxpHoverFrame, theme.edge, transparent, theme.borderColors.commonEdge)

        button.rxpHoverFrame:SetShown(hovered)
    end

    local function elementTextOnHyperlinkClick(_, link, text, button) _G.SetItemRef(link, text, button) end

    local function updateElementRowText(row, element, resetPending)
        row.rxpQuestLink = nil

        local icon = ""
        if element.tag and (element.text or element.rawtext or element.tooltipText) then
            icon = element.icon or addon.icons[element.tag] or ""
        end
        row.icon:SetText(icon)
        row.icon:SetShown(icon ~= "")

        if element.text and element.text ~= " " then
            local questAction

            if addon.settings.profile.activeStepsV2RenderQuestName then
                questAction = element.tag == "accept" and _G.ACCEPT or element.tag == "turnin" and _G.TURN_IN_QUEST
            end

            local hasQuestData = questAction and addon.EnsureQuestData(element.questId)

            if questAction and element.title and element.title ~= "" and hasQuestData then
                row.rxpQuestLink = format("quest:%d", element.questId)
                row.text:SetText(
                    format("%s |cffffff00|Hquest:%d|h[%s]|h|r", questAction, element.questId, element.title))
            else
                row.text:SetText(addon.ReplaceNpcIds(L(element.text)))
            end
        elseif element.tooltipText and element.tooltipText ~= "" then
            local text = element.tooltipText

            if icon ~= "" and text:sub(1, #icon) == icon then text = text:sub(#icon + 1) end

            row.text:SetText(addon.ReplaceNpcIds(L(text)))
        elseif element.rawtext and element.rawtext ~= "" then
            row.text:SetText(addon.ReplaceNpcIds(L(element.rawtext)))
        elseif not element.requestFromServer then
            row.text:SetText("")
        elseif resetPending then
            row.text:SetText(" ")
        end
    end

    local function createElementRow(this)
        local row = CreateFrame("Frame", nil, this.content)
        row:SetHyperlinksEnabled(true)
        row:SetScript("OnHyperlinkClick", elementTextOnHyperlinkClick)
        row:SetScript("OnHyperlinkEnter", addon.ui.v2.Hyperlink_OnEnter)
        row:SetScript("OnHyperlinkLeave", addon.ActiveStepElementOnLeave)

        local button = CreateFrame("CheckButton", nil, row, BackdropTemplateMixin and "BackdropTemplate")

        button:SetSize(11, 11)
        button:SetPoint("TOPLEFT", row, "TOPLEFT", 2, -2)
        button:SetPushedTexture("")

        local checkShort = button:CreateTexture(nil, "OVERLAY")
        checkShort:SetColorTexture(1, 1, 1, 1)
        checkShort:SetSize(4, 1)
        checkShort:SetPoint("CENTER", button, "CENTER", -2, -1)
        checkShort:SetRotation(-math.pi / 4)
        checkShort:Hide()
        button.rxpCheckShort = checkShort

        local checkLong = button:CreateTexture(nil, "OVERLAY")
        checkLong:SetColorTexture(1, 1, 1, 1)
        checkLong:SetSize(6, 1)
        checkLong:SetPoint("CENTER", button, "CENTER", 1, 0)
        checkLong:SetRotation(math.pi / 4)
        checkLong:Hide()
        button.rxpCheckLong = checkLong

        local checkboxHoverFrame = CreateFrame("Frame", nil, button)
        checkboxHoverFrame:SetSize(11, 11)
        checkboxHoverFrame:SetPoint("CENTER", button, "CENTER")
        checkboxHoverFrame:SetFrameLevel(button:GetFrameLevel() + 2)
        checkboxHoverFrame:EnableMouse(false)
        button.rxpHoverFrame = checkboxHoverFrame

        local skipIcon = checkboxHoverFrame:CreateTexture(nil, "OVERLAY")
        skipIcon:SetPoint("TOPLEFT", checkboxHoverFrame, "TOPLEFT", 2, -2)
        skipIcon:SetPoint("BOTTOMRIGHT", checkboxHoverFrame, "BOTTOMRIGHT", -2, 2)
        skipIcon:SetTexture(addon.ui.v2:GetTexture("rxp-skip-step-hover"))

        updateElementCheckbox(button)
        button:SetScript("OnEnter", function(this)
            this.rxpHovered = true
            updateElementCheckbox(this)

            if this:IsForbidden() or _G.GameTooltip:IsForbidden() then return end

            _G.GameTooltip:SetOwner(this.rxpHoverFrame, "ANCHOR_NONE")
            _G.GameTooltip:ClearAllPoints()
            _G.GameTooltip:SetPoint("BOTTOM", this.rxpHoverFrame, "TOP", 0, 6)
            _G.GameTooltip:ClearLines()
            _G.GameTooltip:AddLine(L("Skip step"), 1, 1, 1)

            local element = this:GetParent().element

            if addon.settings.profile.debug and element and element.tooltip then
                _G.GameTooltip:AddLine(tostring(element.tooltip), 0.65, 0.7, 0.9)
            end

            _G.GameTooltip:Show()
        end)
        button:SetScript("OnLeave", function(this)
            this.rxpHovered = nil
            updateElementCheckbox(this)

            if not this:IsForbidden() and not _G.GameTooltip:IsForbidden() then _G.GameTooltip:Hide() end
        end)
        button:SetScript("PostClick", addon.ActiveStepElementPostClick)
        button:HookScript("PostClick", updateElementCheckbox)
        row.button = button

        local theme = addon.v2:GetTheme()
        local icon = row:CreateFontString(nil, "OVERLAY")
        icon:SetFont(theme.font, addon.v2:GetGuideFontSize() - 1, "")
        icon:SetPoint("TOPLEFT", button, "TOPRIGHT", 5, -1)
        row.icon = icon

        local text = row:CreateFontString(nil, "OVERLAY")
        text:SetFont(theme.font, addon.v2:GetGuideFontSize(), "")
        text:SetJustifyH("LEFT")
        text:SetJustifyV("MIDDLE")
        text:SetWordWrap(true)
        text:SetPoint("TOPLEFT", button, "TOPRIGHT", 7, -1)
        row.text = text

        local linkHighlight = row:CreateTexture(nil, "BACKGROUND")
        linkHighlight:SetAllPoints(text)
        linkHighlight:SetTexture("Interface\\Worldmap\\UI-QuestPoi-HighlightBar")
        linkHighlight:SetBlendMode("ADD")
        linkHighlight:Hide()
        row.linkHighlight = linkHighlight

        local rowHoverFrame = CreateFrame("Button", nil, row)
        rowHoverFrame.row = row
        rowHoverFrame:SetFrameLevel(row:GetFrameLevel() + 3)
        rowHoverFrame:EnableMouse(true)
        rowHoverFrame:SetScript("OnEnter", function(this)
            local row = this.row
            if row.rxpQuestLink then
                addon.ui.v2.Hyperlink_OnEnter(row, row.rxpQuestLink)
            elseif row.element.tag == "link" and not row:IsForbidden() and not _G.GameTooltip:IsForbidden() then
                row.linkHighlight:Show()

                _G.GameTooltip:SetOwner(row, "ANCHOR_CURSOR")
                _G.GameTooltip:ClearLines()
                _G.GameTooltip:AddLine(row.element.url, 1, 1, 1, true)
                _G.GameTooltip:Show()
            end
        end)
        rowHoverFrame:SetScript("OnLeave", function(this)
            local row = this.row
            row.linkHighlight:Hide()
            addon.ActiveStepElementOnLeave(row)
        end)
        rowHoverFrame:SetScript("OnClick", function(this, button)
            local row = this.row
            if row.rxpQuestLink then
                elementTextOnHyperlinkClick(row, row.rxpQuestLink, row.text:GetText(), button)
            elseif row.element.tag == "link" then
                addon.ActiveStepElementOnLeave(row)
                addon.comms.OpenLink(row.element.url)
            end
        end)
        rowHoverFrame:Hide()
        row.hoverFrame = rowHoverFrame

        return row
    end

    --[[-----------------------------------------------------------------------------
    Methods
    -------------------------------------------------------------------------------]]
    local methods = {
        ["OnAcquire"] = function(this)
            this:SetWidth(300)
            this:SetHeight(100)
            this:SetTitle(nil)

            this.elementRows = this.elementRows or {}
            this.activeElementRows = 0
            this.noAutoHeight = false
            this:UpdateSubTheme()
        end,

        ["OnRelease"] = function(this)
            local rows = this.elementRows or {}
            local row

            for rowIndex = 1, #rows do
                row = rows[rowIndex]

                releaseElementRow(row)
            end

            this.activeElementRows = 0
            this.noAutoHeight = false
            this.stepTextLabel = nil
            this.rxpElementSnapshots = nil
            this.rxpVisibleElementCount = nil
            this.rxpRenderRevision = nil
            this.rxpRenderTitle = nil
            this.rxpRenderIndex = nil
            this.rxpRenderText = nil
        end,

        ["SetTitle"] = function(this, title)
            this.titletext:SetText(title)
            if title and title ~= "" then
                this.title:SetSize(this.titletext:GetStringWidth() + 10, 16)
                this.title:Show()
            else
                this.title:Hide()
            end
        end,

        ["SetScale"] = function(this, scale) this.frame:SetScale(scale) end,

        ["SetElements"] = function(this, step, watchOnly)
            local rows = this.elementRows
            local previousCount = this.activeElementRows or 0
            local row, element, previousElement, previousStep, rowStep

            local theme, textColor
            if not watchOnly then
                theme = addon.v2:GetTheme()

                textColor = theme.textColor.common
            end

            local visibleCount = 0

            local elements = step.elements or {}
            for elementIndex = 1, #elements do
                element = elements[elementIndex]

                if element and (watchOnly or element.text or element.rawtext or element.tooltipText) then
                    visibleCount = visibleCount + 1
                    row = rows[visibleCount]

                    if not row then
                        row = createElementRow(this)
                        rows[visibleCount] = row
                    end

                    previousElement = row.element
                    previousStep = row.step
                    rowStep = watchOnly and (element.step or step) or step

                    if previousElement ~= element or previousStep ~= rowStep then
                        row.linkHighlight:Hide()
                        addon.ActiveStepElementOnLeave(row)
                        addon.ReleaseActiveStepElement(row)
                    end

                    row.element = element

                    if not watchOnly then
                        row.rxpResetPending = previousElement ~= element

                        row.text:SetTextColor(unpack(textColor))
                        row.text:SetFont(theme.font, addon.v2:GetGuideFontSize(), "")

                        row.button:SetShown(not element.textOnly)
                        row:Show()
                    end

                    if previousElement ~= element or previousStep ~= rowStep then
                        addon.BindActiveStepElement(row, rowStep, element, rowStep.index)
                    end
                end
            end

            for rowIndex = visibleCount + 1, previousCount do releaseElementRow(rows[rowIndex]) end

            this.activeElementRows = visibleCount
            if not watchOnly then
                this.noAutoHeight = visibleCount > 0
                this.rxpElementsDirty = true

                this:RefreshElements(false)
            end

            return visibleCount
        end,

        ["RefreshElements"] = function(this, layout)
            local row, element

            for rowIndex = 1, this.activeElementRows or 0 do
                row = this.elementRows[rowIndex]
                element = row.element

                row.button:SetChecked(element.completed or element.skip or element.textOnly)

                updateElementCheckbox(row.button)
                updateElementRowText(row, element, row.rxpResetPending)

                row.rxpResetPending = nil
            end

            if layout ~= false then
                this.rxpElementsDirty = true
                layoutElements(this)
            end
        end,

        ["LayoutElements"] = function(this) layoutElements(this) end,

        ["LayoutFinished"] = function(this, width, height)
            if this.noAutoHeight then return end

            this:SetHeight((height or 0) + 22)
        end,

        ["OnWidthSet"] = function(this, width)
            local content = this.content
            local contentwidth = width - 4 - 6

            if contentwidth < 0 then contentwidth = 0 end
            content:SetWidth(contentwidth)
            content.width = contentwidth

            layoutElements(this)
        end,

        ["OnHeightSet"] = function(this, height)
            local content = this.content
            local contentheight = height - 22

            if contentheight < 0 then contentheight = 0 end

            content:SetHeight(contentheight)
            content.height = contentheight
        end,

        ["UpdateTheme"] = updateTheme,

        ["UpdateSubTheme"] = function(this)
            local theme = addon.v2:GetTheme()

            addon.ui.v2:ApplyFrameBackdrop(this.card, theme.edge, theme.backgroundColors.common,
                                           theme.borderColors.commonEdge)
            addon.ui.v2:ApplyFrameBackdrop(this.title, theme.edge, theme.backgroundColors.common,
                                           theme.borderColors.commonEdge)
            this.titletext:SetTextColor(unpack(theme.textColor.title))

            local textColor = theme.textColor.common
            local row

            for rowIndex = 1, this.activeElementRows or 0 do
                row = this.elementRows[rowIndex]

                row.text:SetTextColor(unpack(textColor))
                row.text:SetFont(theme.font, addon.v2:GetGuideFontSize(), "")
                row.icon:SetFont(theme.font, addon.v2:GetGuideFontSize() - 1, "")

                updateElementCheckbox(row.button, true)
            end

            this.rxpElementsDirty = true
            layoutElements(this)
        end
    }

    --[[-----------------------------------------------------------------------------
    Constructor
    -------------------------------------------------------------------------------]]
    local function Constructor()
        local frame = CreateFrame("Frame", nil, UIParent, BackdropTemplateMixin and "BackdropTemplate")

        local theme = addon.v2:GetTheme()

        local card = CreateFrame("Frame", nil, frame, BackdropTemplateMixin and "BackdropTemplate")
        card:SetPoint("TOPLEFT", frame, "TOPLEFT", 0, 0)
        card:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", 0, 8)
        addon.ui.v2:AddFrameShadow(card)

        local title = CreateFrame("Frame", nil, card, BackdropTemplateMixin and "BackdropTemplate")
        title:SetFrameLevel(card:GetFrameLevel() + 2)
        title:SetPoint("TOPLEFT", card, "TOPLEFT", 6, 9)
        title:ClearBackdrop()

        local titletext = title:CreateFontString(nil, "OVERLAY")
        titletext:ClearAllPoints()
        titletext:SetPoint("CENTER", title, 0, 0)
        titletext:SetJustifyH("CENTER")
        titletext:SetJustifyV("MIDDLE")
        titletext:SetFont(theme.font, addon.v2:GetGuideFontSize() - 1, "")

        -- Container Support
        local content = CreateFrame("Frame", nil, card)
        content:SetPoint("TOPLEFT", 4, -10)
        content:SetPoint("BOTTOMRIGHT", -6, 4)

        local widget = {
            card = card,
            title = title,
            titletext = titletext,
            content = content,
            frame = frame,
            type = Type
        }

        for method, func in pairs(methods) do widget[method] = func end

        return AceGUI:RegisterAsContainer(widget)
    end

    AceGUI:RegisterWidgetType(Type, Constructor, Version)

end

function addon.ui.v2:RegisterRXPV2ActivePartyStepItem()
    local Type, Version = "RXPV2ActivePartyStepItem", 5
    if not AceGUI or (AceGUI:GetWidgetVersion(Type) or 0) >= Version then return end

    --[[-----------------------------------------------------------------------------
    Methods
    -------------------------------------------------------------------------------]]
    local methods = {
        ["OnAcquire"] = function(this)
            this:SetWidth(300)
            this:SetHeight(100)
            this:SetTitle(nil)
        end,

        ["OnRelease"] = function(this) this.stepTextLabel = nil end,

        ["SetTitle"] = function(this, title)
            if title == "" then
                this.titletext:SetText("")
                this.titletext:SetAlpha(0)
                this.title:SetSize(12, 18)
            else
                this.titletext:SetAlpha(1)
                this.title:SetAlpha(1)
                this.titletext:SetText(title)
                this.title:SetSize(this.titletext:GetStringWidth() + 12, 18)
            end
        end,

        ["SetScale"] = function(this, scale) this.frame:SetScale(scale) end,

        ["LayoutFinished"] = function(this, width, height)
            if this.noAutoHeight then return end

            this:SetHeight((height or 0) + 29)
        end,

        ["OnWidthSet"] = function(this, width)
            local content = this.content
            local contentwidth = width - 8 - 8

            if contentwidth < 0 then contentwidth = 0 end

            content:SetWidth(contentwidth)
            content.width = contentwidth
        end,

        ["OnHeightSet"] = function(this, height)
            local content = this.content
            local contentheight = height - 29

            if contentheight < 0 then contentheight = 0 end

            content:SetHeight(contentheight)
            content.height = contentheight
        end,

        ["UpdateTheme"] = updateTheme,

        ["UpdateSubTheme"] = function(this, payload)
            if not payload then return end

            local theme = addon.v2:GetTheme()

            addon.ui.v2:ApplyFrameBackdrop(this.card, theme.edge, theme.backgroundColors.common,
                                           theme.borderColors.commonEdge)
            addon.ui.v2:ApplyFrameBackdrop(this.title, theme.edge, theme.backgroundColors.common,
                                           theme.borderColors.commonEdge)
            this.titletext:SetTextColor(unpack(theme.textColor.title))
            this.titletext:SetFont(theme.font, addon.v2:GetGuideFontSize() - 1, "")
            this:SetTitle(this.titletext:GetText() or "")

            if this.stepTextLabel then
                local layout = theme.layout and theme.layout.activeStepElement
                this.stepTextLabel:SetColor(unpack(theme.textColor.common))
                this.stepTextLabel:SetFont(theme.font, addon.settings.profile.guideFontSize +
                                          (layout and layout.fontSizeOffset or 0), "")
                this:DoLayout()
            end
        end
    }

    --[[-----------------------------------------------------------------------------
    Constructor
    -------------------------------------------------------------------------------]]
    local function Constructor()
        local frame = CreateFrame("Frame", nil, UIParent, BackdropTemplateMixin and "BackdropTemplate")

        local theme = addon.v2:GetTheme()

        local card = CreateFrame("Frame", nil, frame, BackdropTemplateMixin and "BackdropTemplate")
        card:SetPoint("TOPLEFT", frame, "TOPLEFT", 0, 0)
        card:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", 0, 14)

        addon.ui.v2:ApplyFrameBackdrop(card, theme.edge, theme.backgroundColors.common, theme.borderColors.commonEdge)
        addon.ui.v2:AddFrameShadow(card)

        local title = CreateFrame("Frame", nil, card, BackdropTemplateMixin and "BackdropTemplate")
        title:SetFrameLevel(card:GetFrameLevel() + 2)
        title:SetPoint("TOPLEFT", card, "TOPLEFT", 6, 9)
        title:ClearBackdrop()

        addon.ui.v2:ApplyFrameBackdrop(title, theme.edge, theme.backgroundColors.common, theme.borderColors.commonEdge)

        local titletext = title:CreateFontString(nil, "OVERLAY")
        titletext:ClearAllPoints()
        titletext:SetPoint("CENTER", title, 0, 0)
        titletext:SetJustifyH("CENTER")
        titletext:SetJustifyV("MIDDLE")
        titletext:SetTextColor(unpack(theme.textColor.title))
        titletext:SetFont(theme.font, addon.v2:GetGuideFontSize() - 1, "")

        -- Container Support
        local content = CreateFrame("Frame", nil, card)
        content:SetPoint("TOPLEFT", 8, -10)
        content:SetPoint("BOTTOMRIGHT", -8, 5)

        local widget = {
            card = card,
            title = title,
            titletext = titletext,
            content = content,
            frame = frame,
            type = Type
        }

        for method, func in pairs(methods) do widget[method] = func end

        return AceGUI:RegisterAsContainer(widget)
    end

    AceGUI:RegisterWidgetType(Type, Constructor, Version)

end
